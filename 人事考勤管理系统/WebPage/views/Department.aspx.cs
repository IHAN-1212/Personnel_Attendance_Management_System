using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_views_Department : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        //int rowIndex = ((GridViewRow)((Button)e.CommandSource).NamingContainer).RowIndex;
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr = null;
        string deptState = "";
        int deptCount = 0;
        try
        {
            cmd = new SqlCommand(string.Format("select * from Department where DeptID = '{0}'", e.CommandArgument), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                deptCount = dr.GetInt32(2);
                deptState = dr.GetString(3).Trim();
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
            if (deptState == "on")
            {
                //当前部门状态为开启，执行关闭部门运行状态
                if (deptCount != 0)
                {
                    Response.Write(string.Format("<script >alert('该部门还有员工在职，请先对员工进行调岗再进行关闭部门操作.');</script>"));
                    Response.Write("<script>document.location=document.location;</script>");
                    return;
                }
                else
                {
                    try
                    {
                        cmd = new SqlCommand(string.Format("UPDATE Department SET DeptState = 'off' WHERE DeptID = '{0}'", e.CommandArgument), cn);
                        cn.Open();
                        if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                        {
                            Response.Write("<script Language=JavaScript>alert('部门成功关闭.');</script>");
                            Response.Write("<script>document.location=document.location;</script>");
                            GridView1.DataBind();
                        }
                        else
                        {
                            Response.Write("<script Language=JavaScript>alert('部门关闭失败，请联系管理员处理.');</script>");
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
                //当前部门状态为关闭，执行恢复部门运行状态
                try
                {
                    cmd = new SqlCommand(string.Format("UPDATE Department SET DeptState = 'on' WHERE DeptID = '{0}'", e.CommandArgument), cn);
                    cn.Open();
                    if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                    {
                        Response.Write("<script Language=JavaScript>alert('部门成功恢复运营.');</script>");
                        Response.Write("<script>document.location=document.location;</script>");
                        GridView1.DataBind();
                    }
                    else
                    {
                        Response.Write("<script Language=JavaScript>alert('部门恢复运营失败，请联系管理员处理.');</script>");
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

    protected void Btn_AddDept_ServerClick(object sender, EventArgs e)
    {
        AddDeptDiv.Visible = true;
        GridView1.DataBind();
    }

    protected void Btn_Cencle_ServerClick(object sender, EventArgs e)
    {
        AddDeptDiv.Visible = false;
        AddDeptName.Text = "";
        GridView1.DataBind();
    }

    protected void Btn_Submit_ServerClick(object sender, EventArgs e)
    {
        if (AddDeptName.Text == "")
        {
            Response.Write(string.Format("<script >alert('请填写部门名称.');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr;
        int NewDeptID = 0;
        cmd = new SqlCommand("select DeptName from Department", cn);
        cn.Open();
        dr = cmd.ExecuteReader();
        while (dr.Read())
        {
            if (dr.GetString(0).ToString().Trim() == AddDeptName.Text.Trim())
            {
                Response.Write(string.Format("<script >alert('填写的部门名称与现有部门重复，请检查或重启该部门.');</script>"));
                Response.Write("<script>document.location=document.location;</script>");
                return;
            }
        }
        cn.Close();
        cmd = new SqlCommand("select Top(1) DeptID from Department order by DeptID DESC", cn);
        cn.Open();
        dr = cmd.ExecuteReader();
        while (dr.Read())
        {
            NewDeptID = dr.GetInt32(0) + 1;
        }
        if (NewDeptID == 0)
        {
            Response.Write(string.Format("<script >alert('系统报错，请上报BUG.');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        else if (NewDeptID >= 10000)
        {
            Response.Write(string.Format("<script >alert('数据库溢出，请联系管理员处理.');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        cn.Close();
        try
        {
            cmd = new SqlCommand(string.Format("insert into Department(DeptName,DeptCount,DeptState) values('{0}',0,'on')", AddDeptName.Text.Trim()), cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                Response.Write("<script Language=JavaScript>alert('添加一个新的部门成功.');</script>");
                Response.Write(string.Format("<script Language=JavaScript>alert('这个新部门的部门编号是: {0}.');</script>", NewDeptID));
                Response.Write("<script>document.location=document.location;</script>");
            }
            else
            {
                Response.Write("<script Language=JavaScript>alert('添加一个新的部门失败，请联系管理员处理.');</script>");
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
        AddDeptDiv.Visible = false;
        GridView1.DataBind();
    }

    protected void GridView1_RowUpdating(object sender, GridViewUpdateEventArgs e)
    {
        string NewValue = ((TextBox)GridView1.Rows[e.RowIndex].FindControl("TextBoxDeptName")).Text;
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
            string cmdtext = string.Format("select Count(*) from Department where DeptName = '{0}'", NewValue);
            try
            {
                cmd = new SqlCommand(cmdtext, cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteScalar()) > 0)
                {
                    /*新命名重复*/
                    Response.Write(string.Format("<script >alert('填写的部门名称与现有部门重复，请检查.');</script>"));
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