using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_views_Post : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr = null;
        string postState = "";
        int postCount = 0;
        try
        {
            cmd = new SqlCommand(string.Format("select * from Post where PostID = '{0}'", e.CommandArgument), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                postCount = dr.GetInt32(3);
                postState = dr.GetString(4).Trim();
            }
            cn.Close();
        }
        catch (Exception ex)
        {
            Response.Write(string.Format("<script language=javascript>alert('{0}');</script>", ex.Message));
            Response.Write("<script>document.location=document.location;</script>");
        }
        finally
        {
            if (cn.State == ConnectionState.Open) cn.Close();
        }
        if (e.CommandName == "CloseOrOpen")
        {
            if (postState == "on")
            {
                //当前岗位状态为开启，执行关闭岗位运行状态
                if (postCount != 0)
                {
                    Response.Write(string.Format("<script >alert('该岗位还有员工在职，请先对员工进行调岗再进行关闭岗位操作.');</script>"));
                    Response.Write("<script>document.location=document.location;</script>");
                    return;
                }
                else
                {
                    try
                    {
                        cmd = new SqlCommand(string.Format("UPDATE Post SET PostState = 'off' WHERE PostID = '{0}'", e.CommandArgument), cn);
                        cn.Open();
                        if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                        {
                            Response.Write("<script Language=JavaScript>alert('岗位成功关闭.');</script>");
                            Response.Write("<script>document.location=document.location;</script>");
                            GridView1.DataBind();
                        }
                        else
                        {
                            Response.Write("<script Language=JavaScript>alert('岗位关闭失败，请联系管理员处理.');</script>");
                            Response.Write("<script>document.location=document.location;</script>");
                        }
                    }
                    catch (Exception ex)
                    {
                        Response.Write(string.Format("<script >alert('{0}');</script>", ex.Message));
                        Response.Write("<script>document.location=document.location;</script>");
                    }
                    finally
                    {
                        if (cn.State == ConnectionState.Open) cn.Close();
                    }
                }
            }
            else
            {
                //当前岗位状态为关闭，执行恢复岗位运行状态
                try
                {
                    cmd = new SqlCommand(string.Format("UPDATE Post SET PostState = 'on' WHERE PostID = '{0}'", e.CommandArgument), cn);
                    cn.Open();
                    if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                    {
                        Response.Write("<script Language=JavaScript>alert('岗位成功恢复运营.');</script>");
                        Response.Write("<script>document.location=document.location;</script>");
                        GridView1.DataBind();
                    }
                    else
                    {
                        Response.Write("<script Language=JavaScript>alert('岗位恢复运营失败，请联系管理员处理.');</script>");
                        Response.Write("<script>document.location=document.location;</script>");
                    }
                }
                catch (Exception ex)
                {
                    Response.Write(string.Format("<script >alert('{0}');</script>", ex.Message));
                    Response.Write("<script>document.location=document.location;</script>");
                }
                finally
                {
                    if (cn.State == ConnectionState.Open) cn.Close();
                }
            }
        }
    }

    protected void Btn_Submit_ServerClick(object sender, EventArgs e)
    {
        if (AddPostName.Text == "")
        {
            Response.Write(string.Format("<script >alert('请填写岗位名称.');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr;
        string NewPostID = DropDownList1.SelectedValue.ToString() + "01";
        cmd = new SqlCommand(string.Format("select PostName from Post where DeptID='{0}'", DropDownList1.SelectedValue), cn);
        cn.Open();
        dr = cmd.ExecuteReader();
        while (dr.Read())
        {
            if (dr.GetString(0).ToString().Trim() == AddPostName.Text.Trim())
            {
                Response.Write(string.Format("<script >alert('填写的岗位名称与现有岗位重复，请检查或重启该岗位.');</script>"));
                Response.Write("<script>document.location=document.location;</script>");
                return;
            }
        }

        cn.Close();
        cmd = new SqlCommand(string.Format("select Top(1) PostID from Post where DeptID='{0}' order by PostID DESC", DropDownList1.SelectedValue), cn);
        cn.Open();
        dr = cmd.ExecuteReader();
        while (dr.Read())
        {
            NewPostID = (Convert.ToInt32(dr.GetString(0)) + 1).ToString();
        }

        if (NewPostID.Length != 6 || (Convert.ToInt32(NewPostID) < Convert.ToInt32(DropDownList1.SelectedValue) * 100) || (Convert.ToInt32(NewPostID) >= Convert.ToInt32(DropDownList1.SelectedValue) * 100 + 100))
        {
            Response.Write(string.Format("<script >alert('系统溢出，请上报.');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        cn.Close();
        try
        {
            cmd = new SqlCommand(string.Format("insert into Post(PostID,PostName,PostCount,PostState,DeptID) values('{0}','{1}',0,'on','{2}')", NewPostID, AddPostName.Text.Trim(), DropDownList1.SelectedValue), cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                Response.Write(string.Format("<script Language=JavaScript>alert('添加一个{0}的新岗位成功.');</script>", DropDownList1.SelectedItem));
                Response.Write(string.Format("<script Language=JavaScript>alert('这个新岗位的岗位编号是: {0}.');</script>", NewPostID));
                Response.Write("<script>document.location=document.location;</script>");
            }
            else
            {
                Response.Write("<script Language=JavaScript>alert('添加一个新的岗位失败，请联系管理员处理.');</script>");
                Response.Write("<script>document.location=document.location;</script>");
            }
            cmd.Dispose();
            cn.Close();
        }
        catch (Exception ex)
        {
            Response.Write(string.Format("<script Language=JavaScript>alert('{0}');</script>", ex.Message));
        }
        finally
        {
            if (cn.State == ConnectionState.Open) cn.Close();
        }
        AddPostDiv.Visible = false;
        GridView1.DataBind();
    }

    protected void Btn_Cencle_ServerClick(object sender, EventArgs e)
    {
        AddPostDiv.Visible = false;
        AddPostName.Text = "";
        GridView1.DataBind();
    }

    protected void Btn_AddDept_ServerClick(object sender, EventArgs e)
    {
        AddPostDiv.Visible = true;
        DropDownList1.DataBind();
        GridView1.DataBind();
    }

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        string NewValue = ((TextBox)GridView1.Rows[e.RowIndex].FindControl("TextBoxPostName")).Text;
        if (NewValue == "")
        {
            Response.Write("<script Language=JavaScript>alert('数据为空，请检查.');</script>");
            Response.Write("<script>document.location=document.location;</script>");
            e.Cancel = true;
        }
        else
        {
            SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
            SqlCommand cmd = null;
            string cmdtext = string.Format("select Count(*) from Post where PostName = '{0}'", NewValue);
            try
            {
                cmd = new SqlCommand(cmdtext, cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteScalar()) > 0)
                {
                    /*新命名重复*/
                    Response.Write(string.Format("<script >alert('填写的岗位名称与现有岗位重复，请检查.');</script>"));
                    Response.Write("<script>document.location=document.location;</script>");
                    e.Cancel = true;
                }
            }
            catch (Exception ex)
            {
                Response.Write(string.Format("<script >alert('{0}');</script>", ex.Message));
                Response.Write("<script>document.location=document.location;</script>");
            }
            finally
            {
                if (cn.State == ConnectionState.Open) cn.Close();
            }
        }
    }

    protected void Btn_renovate_ServerClick(object sender, EventArgs e)
    {
        GridView1.DataBind();
    }
}