using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

public partial class WebPage_Home : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        string AttendDate = DateTime.Now.Year.ToString() + "-" + DateTime.Now.Month.ToString() + "-" + DateTime.Now.Day.ToString();//获取当日时间
        if (Request.Cookies["LoginUserStaffID"] == null || Request.Cookies["LoginUserPower"] == null)
            Response.Redirect("~/WebPage/Login.aspx");//判断是否非正常登录，非正常登录则返回登录页
        String LoginUserStaffID = Request.Cookies["LoginUserStaffID"].Value;//获取cookie中的登录用户的职工号
        String LoginUserPower = Request.Cookies["LoginUserPower"].Value;//获取cookie中的登录用户的系统操作权限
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
            cmd = new SqlCommand(string.Format("select count(*) from Attendance where StaffID = '{0}' and AttendanceDate = '{1}'", LoginUserStaffID, AttendDate), cn);
            cn.Open();
            //判断每日考勤索引是否创建
            if (Convert.ToInt32(cmd.ExecuteScalar()) > 0)
            {
                //已创建每日考勤索引，不用创建
                cn.Close();
            }
            else
            {
                //未创建每日考勤索引，创建每日考勤索引
                cn.Close();
                cmd = new SqlCommand(string.Format("insert into Attendance(StaffID,AttendanceDate) values('{0}','{1}')", LoginUserStaffID, AttendDate), cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                {
                    cn.Close();
                }
                else
                {
                    cn.Close();
                    Response.Write("<script Language=JavaScript>alert('系统出错,请联系管理员进行处理.');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                }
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
        //如果是管理员登录就开放管理设置页的入口
        if (LoginUserPower == "o")
        {
            confIn.Visible = false;
        }
        else
        {
            confIn.Visible = true;
        }
    }
}