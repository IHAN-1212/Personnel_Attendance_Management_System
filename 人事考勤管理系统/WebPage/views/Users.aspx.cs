using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_views_Users : System.Web.UI.Page
{
    private string LoginUserStaffID = null;

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void ButtonAlert_Click(object sender, EventArgs e)
    {
        ButtonAlert.Enabled = false;
        ButtonAlert.CssClass = "UNinformationbtn";
        ButtonUpdate.Enabled = true;
        ButtonUpdate.CssClass = "informationbtn";
        ButtonCancel.Enabled = true;
        ButtonCancel.CssClass = "informationbtn";
        TextBox_StaffName.Enabled = true;
        DropDownListSex.Enabled = true;
        TextBox_TEL.Enabled = true;
        TextBox_Email.Enabled = true;
        TextBox_IDNumber.Enabled = true;
        TextBox_Graduate.Enabled = true;
        DropDownListAcademic.Enabled = true;
        TextBox_BankCardNumber.Enabled = true;
        TextBox_Bank.Enabled = true;
        TextBox_Qualification.Enabled = true;
        TextBox_Addr.Enabled = true;
        TextBox_StaffName.CssClass = "openappinput";
        DropDownListSex.CssClass = "openappinput";
        TextBox_TEL.CssClass = "openappinput";
        TextBox_Email.CssClass = "openappinput";
        TextBox_IDNumber.CssClass = "openappinput";
        TextBox_Graduate.CssClass = "openappinput";
        DropDownListAcademic.CssClass = "openappinput";
        TextBox_BankCardNumber.CssClass = "openappinput";
        TextBox_Bank.CssClass = "openappinput";
        TextBox_Qualification.CssClass = "openappmul";
        TextBox_Addr.CssClass = "openappmul";
    }

    protected void ButtonUpdate_Click(object sender, EventArgs e)
    {
        if (TextBox_StaffName.Text == "" || TextBox_BasicSalary.Text == "" || TextBox_TEL.Text == "" || TextBox_Email.Text == "" || TextBox_IDNumber.Text == "" || TextBox_Graduate.Text == "" || TextBox_BankCardNumber.Text == "" || TextBox_Bank.Text == "" || TextBox_Addr.Text == "")
        {
            Response.Write("<script Language=JavaScript>alert('数据为空，请检查.');</script>");
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        try
        {
            cmd = new SqlCommand(string.Format("update Users set TEL = '{0}' where StaffID = '{1}' ", TextBox_TEL.Text.Trim(), TextBox_StaffID.Text), cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                cn.Close();
                cmd = new SqlCommand(string.Format("update Staff set" +
                    " Email = '{0}',StaffName = '{1}',Sex= '{2}',Addr= '{3}',IDNumber= '{4}',Graduate= '{5}',Academic= '{6}',Qualification= '{7}'," +
                    "BankCardNumber= '{8}',Bank= '{9}' where StaffID = '{10}' ",
                    TextBox_Email.Text,
                    TextBox_StaffName.Text,
                    DropDownListSex.SelectedValue,
                    TextBox_Addr.Text,
                    TextBox_IDNumber.Text,
                    TextBox_Graduate.Text,
                    DropDownListAcademic.SelectedValue,
                    TextBox_Qualification.Text,
                    TextBox_BankCardNumber.Text,
                    TextBox_Bank.Text,
                    TextBox_StaffID.Text), cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                {
                    Response.Write("<script Language=JavaScript>alert('个人信息更改成功!');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                    GridView1.DataBind();
                    informationtabview.Visible = false;
                }
                else
                {
                    Response.Write("<script Language=JavaScript>alert('个人信息更改失败!');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                }
            }
            else
            {
                Response.Write("<script Language=JavaScript>alert('个人信息更改失败!');</script>");
                Response.Write("<script>document.location=document.location;</script>");
            }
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

    protected void ButtonCancel_Click(object sender, EventArgs e)
    {
        informationtabview.Visible = false;
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "Information")
        {
            informationtabview.Visible = true;
            DropDownListDept.Enabled = true;
            DropDownListPost.Enabled = true;
            DropDownListSex.Enabled = true;
            TextBox_StaffID.Text = e.CommandArgument.ToString();
            SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
            SqlCommand cmd = null;
            SqlDataReader dr = null;
            try
            {
                cmd = new SqlCommand(string.Format("select * from Staff where StaffID = '{0}'", e.CommandArgument.ToString()), cn);
                cn.Open();
                dr = cmd.ExecuteReader();
                string sex;
                while (dr.Read())
                {
                    TextBox_StaffName.Text = dr.GetString(2).Trim();//通过cookie中的职工号来获取职工姓名
                    TextBox_Email.Text = dr.GetString(1).Trim();
                    sex = dr.GetString(3).Trim();
                    DropDownListSex.SelectedValue = sex;
                    TextBox_Addr.Text = dr.GetString(4).Trim();
                    TextBox_IDNumber.Text = dr.GetString(5).Trim();
                    TextBox_Graduate.Text = dr.GetString(6).Trim();
                    DropDownListAcademic.SelectedValue = dr.GetString(7).Trim();
                    TextBox_Qualification.Text = dr.GetString(8).Trim();
                    TextBox_BankCardNumber.Text = dr.GetString(9).Trim();
                    TextBox_Bank.Text = dr.GetString(10).Trim();
                }
                cn.Close();
                cmd = new SqlCommand(string.Format("select * from Users where StaffID = '{0}'", e.CommandArgument.ToString()), cn);
                cn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    TextBox_UserPwd.Text = dr.GetString(1).Trim();
                    TextBox_TEL.Text = dr.GetString(3).Trim();
                    DropDownList_Power.SelectedValue = dr.GetString(2).Trim();
                }
                cn.Close();
                cmd = new SqlCommand(string.Format("select * from Office where StaffID = '{0}'", e.CommandArgument.ToString()), cn);
                cn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    DropDownListPost.Enabled = true;
                    DropDownListDept.SelectedValue = dr.GetInt32(1).ToString().Trim();
                    DropDownListPost.SelectedValue = dr.GetString(2).Trim();
                    DropDownList_EmType.SelectedValue = dr.GetString(3).Trim();
                    DropDownList_InState.SelectedValue = dr.GetString(4).Trim();
                    TextBox_Hiredate.Text = dr.GetDateTime(5).ToString("yyyy-MM-dd").Trim();
                    TextBox_BasicSalary.Text = dr.GetDecimal(6).ToString().Trim();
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
                DropDownListDept.Enabled = false;
                DropDownListPost.Enabled = false;
                DropDownListSex.Enabled = false;
            }
        }
    }

    protected void ButtonExit_Click(object sender, EventArgs e)
    {
        informationtabview.Visible = false;
    }

    protected void Btn_renovate_ServerClick(object sender, EventArgs e)
    {
        GridView1.DataBind();
    }

    protected void ButtonAddStaff_Click(object sender, EventArgs e)
    {
        if (TextBox_AddStaffName.Text == "" || TextBox_AddBasicSalary.Text == "" || TextBox_AddTEL.Text == "" || TextBox_AddEmail.Text == "" || TextBox_AddIDNumber.Text == "" || TextBox_AddGraduate.Text == "" || TextBox_AddBankCardNumber.Text == "" || TextBox_AddBank.Text == "" || TextBox_AddAddr.Text == "")
        {
            Response.Write("<script Language=JavaScript>alert('数据为空，请检查.');</script>");
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr;
        string maxstaffsortid = "select MAX(substring(StaffID,7,9)) from Staff";
        int newsortid = 0;
        try
        {
            cmd = new SqlCommand(maxstaffsortid, cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                newsortid = Convert.ToInt32(dr.GetString(0)) + 1;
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
        string newid = DropDownList_AddPost.SelectedValue.ToString() + newsortid.ToString();
        string insertcmd1 = string.Format("INSERT INTO[Staff]([StaffID],[Email],[StaffName],[Sex],[Addr],[IDNumber],[Graduate],[Academic],[Qualification],[BankCardNumber],[Bank]) VALUES('{0}', '{1}', '{2}', '{3}', '{4}', '{5}', '{6}', '{7}', '{8}', '{9}', '{10}')"
         , newid, TextBox_AddEmail.Text.Trim(), TextBox_AddStaffName.Text.Trim(), DropDownList_AddSex.SelectedValue, TextBox_AddAddr.Text.Trim(), TextBox_AddIDNumber.Text.Trim(), TextBox_AddGraduate.Text.Trim(), DropDownList_AddAcademic.SelectedValue, TextBox_AddQualification.Text.Trim(), TextBox_AddBankCardNumber.Text.Trim(), TextBox_AddBank.Text.Trim());
        string insertcmd2 = string.Format("INSERT INTO [Office] ([StaffID],[DeptID],[PostID],[EmType],[InState],[Hiredate],[BasicSalary])" +
            " VALUES('{0}', '{1}', '{2}', '{3}', '{4}', CONVERT(varchar(12) , getdate(), 112 ), '{5}')", newid, DropDownList_AddDept.SelectedValue, DropDownList_AddPost.SelectedValue, DropDownList_AddEmType.SelectedValue, DropDownList_AddInState.SelectedValue, TextBox_AddBasicSalary.Text);
        string insertcmd3 = string.Format("INSERT INTO .[Users] ([StaffID],[UserPwd],[Power],[TEL]) VALUES('{0}', '123456', '{1}', '{2}')", newid, DropDownList_AddPower.SelectedValue, TextBox_AddTEL.Text.Trim());
        string insertcmd4 = string.Format("UPDATE [Department] SET [DeptCount] = (SELECT [DeptCount]+1 FROM [Department] WHERE [DeptID]='{0}') WHERE [DeptID]='{1}'", DropDownList_AddDept.SelectedValue, DropDownList_AddDept.SelectedValue);
        string insertcmd5 = string.Format("UPDATE [Post] SET [PostCount] = (SELECT [PostCount]+1 FROM [Post] WHERE [PostID]='{0}') WHERE [PostID]='{1}'", DropDownList_AddPost.SelectedValue, DropDownList_AddPost.SelectedValue);
        try
        {
            if (cn.State == ConnectionState.Open) cn.Close();
            cmd = new SqlCommand(insertcmd1, cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                if (cn.State == ConnectionState.Open) cn.Close();
                cmd = new SqlCommand(insertcmd2, cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                {
                    if (cn.State == ConnectionState.Open) cn.Close();
                    cmd = new SqlCommand(insertcmd3, cn);
                    cn.Open();
                    if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                    {
                        if (cn.State == ConnectionState.Open) cn.Close();
                        cmd = new SqlCommand(insertcmd4, cn);
                        cn.Open();
                        if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                        {
                            if (cn.State == ConnectionState.Open) cn.Close();
                            cmd = new SqlCommand(insertcmd5, cn);
                            cn.Open();
                            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                            {
                                Response.Write("<script Language=JavaScript>alert('新员工档案添加成功!');</script>");
                                Response.Write("<script>document.location=document.location;</script>");
                                GridView1.DataBind();
                            }
                            else
                            {
                                Response.Write("<script Language=JavaScript>alert('新员工档案添加失败!');</script>");
                                Response.Write("<script>document.location=document.location;</script>");
                            }
                        }
                        else
                        {
                            Response.Write("<script Language=JavaScript>alert('新员工档案添加失败!');</script>");
                            Response.Write("<script>document.location=document.location;</script>");
                        }
                    }
                    else
                    {
                        Response.Write("<script Language=JavaScript>alert('新员工档案添加失败!');</script>");
                        Response.Write("<script>document.location=document.location;</script>");
                    }
                }
                else
                {
                    Response.Write("<script Language=JavaScript>alert('新员工档案添加失败!');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                }
            }
            else
            {
                Response.Write("<script Language=JavaScript>alert('新员工档案添加失败!');</script>");
                Response.Write("<script>document.location=document.location;</script>");
            }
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

    protected void ButtonAddStaffUpset_Click(object sender, EventArgs e)
    {
        TextBox_AddStaffName.Text = "";
        TextBox_AddBasicSalary.Text = "";
        TextBox_AddTEL.Text = "";
        TextBox_AddEmail.Text = "";
        TextBox_AddIDNumber.Text = "";
        TextBox_AddGraduate.Text = "";
        TextBox_AddBankCardNumber.Text = "";
        TextBox_AddBank.Text = "";
        TextBox_AddQualification.Text = "";
        TextBox_AddAddr.Text = "";
    }

    protected void ButtonAddStaffExit_Click(object sender, EventArgs e)
    {
        ButtonAddStaffUpset_Click(e, new EventArgs());
        addstafftabview.Visible = false;
    }

    protected void DropDownList_AddDept_SelectedIndexChanged(object sender, EventArgs e)
    {
        DropDownList_AddPost.Items.Clear();
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr;
        try
        {
            cmd = new SqlCommand(string.Format("select PostID,PostName from Post where DeptID = '{0}' and PostState = 'on'", DropDownList_AddDept.SelectedValue), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                DropDownList_AddPost.Items.Add(new ListItem(dr.GetString(1).Trim(), dr.GetString(0).Trim()));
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

    protected void Btn_add_ServerClick(object sender, EventArgs e)
    {
        addstafftabview.Visible = true;
        DropDownList_AddPost_Init(e, new EventArgs());
    }

    protected void DropDownList_AddPost_Init(object sender, EventArgs e)
    {
        DropDownList_AddPost.Items.Clear();
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr;
        try
        {
            if (DropDownList_AddDept.SelectedValue == "")
            {
                cmd = new SqlCommand(string.Format("select PostID,PostName from Post where DeptID = '1000' and PostState = 'on'"), cn);
            }
            else
            {
                cmd = new SqlCommand(string.Format("select PostID,PostName from Post where DeptID = '{0}' and PostState = 'on'", DropDownList_AddDept.SelectedValue), cn);
            }
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                DropDownList_AddPost.Items.Add(new ListItem(dr.GetString(1).Trim(), dr.GetString(0).Trim()));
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
}