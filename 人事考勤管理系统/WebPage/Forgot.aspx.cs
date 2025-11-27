using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_Forgot : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void Btn_Change_ServerClick(object sender, EventArgs e)
    {
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        string ForgotUserIDNumber = TextBox_IDNumber.Text.Trim();
        string ForgotUserStaffID = TextBox_StaffID.Text.Trim();
        string ForgotUserNewPwd = TextBox_NewPassWord.Text.Trim();
        string ForgotUserAgainPwd = TextBox_AgainPassWord.Text.Trim();
        if (ForgotUserAgainPwd == "" || ForgotUserStaffID == "" || ForgotUserIDNumber == "" || ForgotUserAgainPwd == "")
        {
            Response.Write("<script >alert('输入为空，请检查.');</script>");
            Response.Write("<script>document.location=document.location;</script>");
        }
        if (ForgotUserNewPwd == ForgotUserAgainPwd)
        {
            string cmdtext = string.Format("select count(*) from Staff where StaffID ='{0}' and IDNumber ='{1}'", ForgotUserStaffID, ForgotUserIDNumber);
            cmd = new SqlCommand(cmdtext, cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteScalar()) > 0)
            {
                cn.Close();
                cmdtext = string.Format("update Users set UserPwd = '{0}' where StaffID = '{1}' ", ForgotUserNewPwd, ForgotUserStaffID);
                cmd = new SqlCommand(cmdtext, cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                {
                    Response.Write("<script >alert('密码更改成功，返回登录页面.');window.location.href='Login.aspx';</script>");
                }
                else
                {
                    Response.Write("<script >alert('密码更改失败，请联系系统管理员处理.');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                }
            }
            else
            {
                Response.Write("<script >alert('员工号或身份证号码有误，请检查.');</script>");
                Response.Write("<script>document.location=document.location;</script>");
            }
        }
        else
        {
            Response.Write("<script >alert('两次输入的密码不一致，请检查.');</script>");
            Response.Write("<script>document.location=document.location;</script>");
        }
    }
}