using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_Information : System.Web.UI.Page
{
    private string LoginUserStaffID = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.Cookies["LoginUserStaffID"] == null || Request.Cookies["LoginUserPower"] == null)
            Response.Redirect("~/WebPage/Login.aspx");//判断是否非正常登录，非正常登录则返回登录页
        LoginUserStaffID = Request.Cookies["LoginUserStaffID"].Value;//获取cookie中的登录用户的职工号
        TextBox_StaffID.Text = LoginUserStaffID;
        string LoginUserPower = Request.Cookies["LoginUserPower"].Value;//获取cookie中的登录用户的系统操作权限
        if (!IsPostBack)
        {
            UpdateTable();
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

    protected void UpdateTable()
    {
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr = null;
        try
        {
            cmd = new SqlCommand(string.Format("select * from Staff where StaffID = '{0}'", LoginUserStaffID), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                StaffName.Text = dr.GetString(2);//通过cookie中的职工号来获取职工姓名
                TextBox_StaffName.Text = dr.GetString(2);
                TextBox_Email.Text = dr.GetString(1).Trim();
                DropDownListSex.Enabled = true;
                DropDownListSex.SelectedValue = dr.GetString(3).Trim();
                TextBox_Addr.Text = dr.GetString(4);
                TextBox_IDNumber.Text = dr.GetString(5);
                TextBox_Graduate.Text = dr.GetString(6);
                DropDownListAcademic.SelectedValue = dr.GetString(7).Trim();
                TextBox_Qualification.Text = dr.GetString(8);
                TextBox_BankCardNumber.Text = dr.GetString(9);
                TextBox_Bank.Text = dr.GetString(10);
            }
            cn.Close();
            cmd = new SqlCommand(string.Format("select * from Users where StaffID = '{0}'", LoginUserStaffID), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                TextBox_UserPwd.Text = dr.GetString(1);
                TextBox_TEL.Text = dr.GetString(3);
                DropDownList_Power.SelectedValue = dr.GetString(2).Trim();
            }
            cn.Close();
            cmd = new SqlCommand(string.Format("select * from Office where StaffID = '{0}'", LoginUserStaffID), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                DropDownListDept.SelectedValue = dr.GetInt32(1).ToString().Trim();
                DropDownListPost.SelectedValue = dr.GetString(2).Trim();
                DropDownList_EmType.SelectedValue = dr.GetString(3).Trim();
                DropDownList_InState.SelectedValue = dr.GetString(4).Trim();
                TextBox_Hiredate.Text = dr.GetDateTime(5).ToString("yyyy-MM-dd");
                TextBox_BasicSalary.Text = dr.GetDecimal(6).ToString();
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
            DropDownListSex.Enabled = false;
        }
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
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        try
        {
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
                LoginUserStaffID), cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                Response.Write("<script Language=JavaScript>alert('个人信息更改成功!');</script>");
                Response.Write("<script>document.location=document.location;</script>");
                Response.Redirect("Information.aspx");
            }
            else
            {
                Response.Write("<script Language=JavaScript>alert('个人信息更改失败!');</script>");
                Response.Write("<script>document.location=document.location;</script>");
                Response.Redirect("Information.aspx");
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
        Response.Redirect("Information.aspx");
    }
}