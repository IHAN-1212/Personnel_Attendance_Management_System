using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_Login : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void Btn_Login_ServerClick(object sender, EventArgs e)
    {
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr = null;
        string uid = TextBox_UserName.Text.Trim();
        string pwd = TextBox_PassWord.Text.Trim();
        LoginState.Text = "";
        string cmdtext = string.Format("select Count(*) from Users " +
            "where ( StaffID ='{0}' and UserPwd='{1}') or ( TEL ='{2}' and UserPwd='{3}')", uid, pwd, uid, pwd);
        try
        {
            cmd = new SqlCommand(cmdtext, cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteScalar()) > 0)
            {
                cn.Close();
                cmdtext = string.Format("select StaffID,Power from Users where ( StaffID ='{0}' or TEL ='{1}' ) and UserPwd='{2}'", uid, uid, pwd);
                cmd = new SqlCommand(cmdtext, cn);
                cn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    HttpCookie cookie = new HttpCookie("LoginUserStaffID");
                    Response.Cookies["LoginUserStaffID"].Value = dr.GetString(0);
                    Response.Cookies["LoginUserStaffID"].Expires = DateTime.MinValue;
                    cookie = new HttpCookie("LoginUserPower");
                    Response.Cookies["LoginUserPower"].Value = dr.GetString(1);
                    Response.Cookies["LoginUserPower"].Expires = DateTime.MinValue;
                }
                Response.Redirect("~/WebPage/Home.aspx");
            }
            else
            {
                LoginState.Text = "员工号/手机号/密码输入错误或未输入.";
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

    protected void Forgot_Click(object sender, EventArgs e)
    {
        Response.Redirect("~/WebPage/Forgot.aspx");
    }
}