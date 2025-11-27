using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_views_Transfer : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void Btn_NewTransfer_ServerClick(object sender, EventArgs e)
    {
        TransferAddForm.Visible = true;
        InformationTab.Visible = false;
        TextBox_StaffID.Text = "";
    }

    protected void Btn_Cencle_ServerClick(object sender, EventArgs e)
    {
        TransferAddForm.Visible = false;
        InformationTab.Visible = false;
        GridView1.DataBind();
    }

    protected void Btn_Search_ServerClick(object sender, EventArgs e)
    {
        if (TextBox_StaffID.Text == "")
        {
            Response.Write(string.Format("<script >alert('请填写员工编号.');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr;
        try
        {
            InformationTab.Visible = true;
            cmd = new SqlCommand(string.Format("select * from Staff where StaffID = '{0}'", TextBox_StaffID.Text.Trim()), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                TextBox_StaffName.Text = dr.GetString(2);
                TextBox_Sex.Text = dr.GetString(3).Trim() == "man" ? "男" : (dr.GetString(3).Trim() == "woman" ? "女" : "其他");
            }
            cn.Close();
            cmd = new SqlCommand(string.Format("select * from Users where StaffID = '{0}'", TextBox_StaffID.Text.Trim()), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                DropDownListPower.SelectedValue = dr.GetString(2);
                DropDownListPowerNow.SelectedValue = dr.GetString(2);
            }
            cn.Close();
            cmd = new SqlCommand(string.Format("select * from Office where StaffID = '{0}'", TextBox_StaffID.Text.Trim()), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                DropDownListDept.SelectedValue = dr.GetInt32(1).ToString();
                DropDownListPost.SelectedValue = dr.GetString(2).Trim();
                DropDownListEmType.SelectedValue = dr.GetString(3);
                DropDownListInState.SelectedValue = dr.GetString(4);
                TextBox_BasicSalary.Text = dr.GetDecimal(6).ToString();
                DropDownListDeptNow.SelectedValue = dr.GetInt32(1).ToString();
                PostNow_Init();
                DropDownListPostNow.SelectedValue = dr.GetString(2).Trim();
                DropDownListEmTypeNow.SelectedValue = dr.GetString(3);
                DropDownListInStateNow.SelectedValue = dr.GetString(4);
                TextBox_BasicSalaryNow.Text = dr.GetDecimal(6).ToString();
            }
            cn.Close();
        }
        catch (Exception ex)
        {
            Response.Write(string.Format("<script Language=JavaScript>alert('{0}');</script>", ex.Message));
            Response.Write("<script>document.location=document.location;</script>");
        }
        finally
        {
            if (cn.State == ConnectionState.Open) cn.Close();
        }
    }

    protected void PostNow_Init()
    {
        DropDownListPostNow.Items.Clear();
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr;
        try
        {
            cmd = new SqlCommand(string.Format("select PostID,PostName from Post where DeptID = '{0}'", DropDownListDeptNow.SelectedValue), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                DropDownListPostNow.Items.Add(new ListItem(dr.GetString(1).Trim(), dr.GetString(0).Trim()));
            }
            cn.Close();
        }
        catch (Exception ex)
        {
            Response.Write(string.Format("<script Language=JavaScript>alert('{0}');</script>", ex.Message));
            Response.Write("<script>document.location=document.location;</script>");
        }
        finally
        {
            if (cn.State == ConnectionState.Open) cn.Close();
        }
    }

    protected void DropDownListDeptNow_SelectedIndexChanged(object sender, EventArgs e)
    {
        PostNow_Init();
    }

    protected void Btn_TSubmit_ServerClick(object sender, EventArgs e)
    {
        string countcmd1 = string.Format("UPDATE [Department] SET [DeptCount] = (SELECT [DeptCount]-1 FROM [Department] WHERE [DeptID]='{0}') WHERE [DeptID]='{1}'", DropDownListDept.SelectedValue, DropDownListDept.SelectedValue);
        string countcmd2 = string.Format("UPDATE [Post] SET [PostCount] = (SELECT [PostCount]-1 FROM [Post] WHERE [PostID]='{0}') WHERE [PostID]='{1}'", DropDownListPost.SelectedValue, DropDownListPost.SelectedValue);
        string countcmd3 = string.Format("UPDATE [Department] SET [DeptCount] = (SELECT [DeptCount]+1 FROM [Department] WHERE [DeptID]='{0}') WHERE [DeptID]='{1}'", DropDownListDeptNow.SelectedValue, DropDownListDeptNow.SelectedValue);
        string countcmd4 = string.Format("UPDATE [Post] SET [PostCount] = (SELECT [PostCount]+1 FROM [Post] WHERE [PostID]='{0}') WHERE [PostID]='{1}'", DropDownListPostNow.SelectedValue, DropDownListPostNow.SelectedValue);

        if (TextBox_Instructions.Text == "")
        {
            Response.Write(string.Format("<script >alert('请填写调整理由.');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        try
        {
            cmd = new SqlCommand(string.Format("INSERT INTO Transfer(StaffID,TransferTime,Instructions,OriginalDeptID,NowDeptID,OriginalPostID,NowPostID,OriginalBasicSalary,NowBasicSalary,OriginalEmType,NewEmType,OriginalInState,NewInState,OriginalPower,NewPower) " +
                "VALUES('{0}', GETDATE(), '{1}', '{2}', '{3}', '{4}', '{5}', '{6}', '{7}', '{8}', '{9}', '{10}', '{11}', '{12}', '{13}')",
                TextBox_StaffID.Text.Trim(),
                TextBox_Instructions.Text.Trim(),
                DropDownListDept.SelectedValue,
                DropDownListDeptNow.SelectedValue,
                DropDownListPost.SelectedValue,
                DropDownListPostNow.SelectedValue,
                TextBox_BasicSalary.Text,
                TextBox_BasicSalaryNow.Text.Trim(),
                DropDownListEmType.SelectedValue,
                DropDownListEmTypeNow.SelectedValue,
                DropDownListInState.SelectedValue,
                DropDownListInStateNow.SelectedValue,
                DropDownListPower.SelectedValue,
                DropDownListPowerNow.SelectedValue
                ), cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                GridView1.DataBind();
                //表成功添加
                if (cn.State == ConnectionState.Open) cn.Close();
                cmd = new SqlCommand(string.Format("update Users set Power = '{0}' where StaffID = '{1}' ", DropDownListPowerNow.SelectedValue, TextBox_StaffID.Text.Trim()), cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                {
                    if (cn.State == ConnectionState.Open) cn.Close();
                    string cmdtext = string.Format("update Office set DeptID = '{0}',PostID = '{1}',EmType = '{2}',InState = '{3}',BasicSalary = '{4}' where StaffID = '{5}' ", DropDownListDeptNow.SelectedValue, DropDownListPostNow.SelectedValue, DropDownListEmTypeNow.SelectedValue, DropDownListInStateNow.SelectedValue, TextBox_BasicSalaryNow.Text.Trim(), TextBox_StaffID.Text.Trim());
                    cmd = new SqlCommand(cmdtext, cn);
                    cn.Open();
                    if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                    {
                        if (cn.State == ConnectionState.Open) cn.Close();
                        cmd = new SqlCommand(countcmd1, cn);
                        cn.Open();
                        if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                        {
                            if (cn.State == ConnectionState.Open) cn.Close();
                            cmd = new SqlCommand(countcmd2, cn);
                            cn.Open();
                            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                            {
                                if (cn.State == ConnectionState.Open) cn.Close();
                                cmd = new SqlCommand(countcmd3, cn);
                                cn.Open();
                                if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                                {
                                    if (cn.State == ConnectionState.Open) cn.Close();
                                    cmd = new SqlCommand(countcmd4, cn);
                                    cn.Open();
                                    if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                                    {
                                        InformationTab.Visible = false;
                                        TransferAddForm.Visible = false;
                                        GridView1.DataBind();
                                    }
                                    else
                                    {
                                        Response.Write("<script Language=JavaScript>alert('人事调整修改信息失败!');</script>");
                                        Response.Write("<script>document.location=document.location;</script>");
                                    }
                                }
                                else
                                {
                                    Response.Write("<script Language=JavaScript>alert('人事调整修改信息失败!');</script>");
                                    Response.Write("<script>document.location=document.location;</script>");
                                }
                            }
                            else
                            {
                                Response.Write("<script Language=JavaScript>alert('人事调整修改信息失败!');</script>");
                                Response.Write("<script>document.location=document.location;</script>");
                            }
                        }
                        else
                        {
                            Response.Write("<script Language=JavaScript>alert('人事调整修改信息失败!');</script>");
                            Response.Write("<script>document.location=document.location;</script>");
                        }
                    }
                    else
                    {
                        Response.Write("<script Language=JavaScript>alert('人事调整修改信息失败!');</script>");
                        Response.Write("<script>document.location=document.location;</script>");
                    }
                }
                else
                {
                    Response.Write("<script Language=JavaScript>alert('人事调整修改信息失败!');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                }
                //修改对应表
            }
            else
            {
                Response.Write("<script Language=JavaScript>alert('人事调整表创建失败!');</script>");
                Response.Write("<script>document.location=document.location;</script>");
            }
            cmd.Dispose();
            cn.Close();
        }
        catch (Exception ex)
        {
            Response.Write(string.Format("<script Language=JavaScript>alert('{0}');</script>", ex.Message));
            Response.Write("<script>document.location=document.location;</script>");
        }
        finally
        {
            if (cn.State == ConnectionState.Open) cn.Close();
        }
    }

    protected void Btn_TCencle_ServerClick(object sender, EventArgs e)
    {
        InformationTab.Visible = false;
    }
}