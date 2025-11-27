using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_Configuration : System.Web.UI.Page
{
    private string LoginUserStaffID = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.Cookies["LoginUserStaffID"] == null || Request.Cookies["LoginUserPower"] == null)
                Response.Redirect("~/WebPage/Login.aspx");//判断是否非正常登录，非正常登录则返回登录页
            LoginUserStaffID = Request.Cookies["LoginUserStaffID"].Value;//获取cookie中的登录用户的职工号
            string LoginUserPower = Request.Cookies["LoginUserPower"].Value;//获取cookie中的登录用户的系统操作权限
            SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
            SqlCommand cmd = null;
            SqlDataReader dr = null;
            try
            {
                cmd = new SqlCommand(string.Format("select StaffName from Staff where StaffID = '{0}'", LoginUserStaffID), cn);
                cn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    StaffName.Text = dr.GetString(0);//通过cookie中的职工号来获取职工姓名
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
            if (LoginUserPower == "p")
            {
                conf_Ap.Visible = false;
            }
            else if (LoginUserPower == "a")
            {
                conf_CM.Visible = false;
                conf_SM.Visible = false;
                conf_Ts.Visible = false;
            }
            else if (LoginUserPower == "d")
            {
                conf_As.Visible = false;
                conf_CM.Visible = false;
                conf_SM.Visible = false;
            }
        }
    }
}