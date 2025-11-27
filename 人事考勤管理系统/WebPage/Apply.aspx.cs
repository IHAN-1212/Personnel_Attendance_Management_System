using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_Apply : System.Web.UI.Page
{
    private string LoginUserStaffID = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Request.Cookies["LoginUserStaffID"] == null || Request.Cookies["LoginUserPower"] == null)
            Response.Redirect("~/WebPage/Login.aspx");//判断是否非正常登录，非正常登录则返回登录页
        LoginUserStaffID = Request.Cookies["LoginUserStaffID"].Value;//获取cookie中的登录用户的职工号
        TextBox_ID.Text = LoginUserStaffID;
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
        //如果是管理员登录就开放管理设置页的入口
        if (LoginUserPower == "o")
        {
            confIn.Visible = false;
        }
        else
        {
            confIn.Visible = true;
        }
        GridView1_Init();
    }

    protected void GridView1_Init()
    {
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlDataAdapter da = null;
        DataSet ds = null;
        try
        {
            cn.Open();
            da = new SqlDataAdapter(string.Format("select ApplyID as 单据编号," +
                "ApplyType as 申请类型,ApplyTime as 申请时间,convert(char(10), ApplyStart, 126) as 开始时间,convert(char(10), ApplyOff, 126) as 结束时间,ApplyAllDay as 总天数," +
                "ApplyState as 表单状态,(select StaffName from Staff where Apply.ApproveStaffID=Staff.StaffID) as 审批人,ApproveTime as 审批时间,ApproveResult as 审批状态 " +
                "from Apply where ApplyStaffID = '{0}'order by ApplyTime DESC", LoginUserStaffID), cn);
            ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds.Tables[0];
            GridView1.DataBind();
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

    protected int MonthDay(int Month)
    {
        int day = 0;
        switch (Month)
        {
            case 1:
            case 3:
            case 5:
            case 7:
            case 8:
            case 10:
            case 12: day = 31; break;
            case 4:
            case 6:
            case 9:
            case 11: day = 30; break;
            case 2:
                {
                    if (DateTime.Now.Year % 4 == 0 && DateTime.Now.Year % 100 != 0 || DateTime.Now.Year % 400 == 0)
                        day = 29;
                    else
                        day = 28;
                    break;
                }
        }
        return day;
    }

    protected void DropDownList1_Init(object sender, EventArgs e)
    {
        DropDownList1.Items.Clear();
        for (int i = DateTime.Now.Month; i <= 12; i++)
        {
            DropDownList1.Items.Add(i.ToString("00"));
        }
        for (int i = 1; i < DateTime.Now.Month; i++)
        {
            DropDownList1.Items.Add(i.ToString("00"));
        }
    }

    protected void DropDownList2_Init(object sender, EventArgs e)
    {
        int day = MonthDay(DateTime.Now.Month);
        DropDownList2.Items.Clear();
        for (int i = DateTime.Now.Day; i <= day; i++)
        {
            DropDownList2.Items.Add(i.ToString("00"));
        }
        for (int i = 1; i < DateTime.Now.Day; i++)
        {
            DropDownList2.Items.Add(i.ToString("00"));
        }
    }

    protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
    {
        int day = MonthDay(Convert.ToInt32(DropDownList1.SelectedValue));
        DropDownList2.Items.Clear();
        for (int i = 1; i <= day; i++)
        {
            DropDownList2.Items.Add(i.ToString("00"));
        }
    }

    protected void DropDownList3_Init(object sender, EventArgs e)
    {
        DropDownList3.Items.Clear();
        for (int i = DateTime.Now.Month; i <= 12; i++)
        {
            DropDownList3.Items.Add(i.ToString("00"));
        }
        for (int i = 1; i < DateTime.Now.Month; i++)
        {
            DropDownList3.Items.Add(i.ToString("00"));
        }
    }

    protected void DropDownList3_SelectedIndexChanged(object sender, EventArgs e)
    {
        int day = MonthDay(Convert.ToInt32(DropDownList1.SelectedValue));
        DropDownList4.Items.Clear();
        for (int i = 1; i <= day; i++)
        {
            DropDownList4.Items.Add(i.ToString("00"));
        }
    }

    protected void DropDownList4_Init(object sender, EventArgs e)
    {
        int day = MonthDay(DateTime.Now.Month);
        DropDownList4.Items.Clear();
        for (int i = DateTime.Now.Day; i <= day; i++)
        {
            DropDownList4.Items.Add(i.ToString("00"));
        }
        for (int i = 1; i < DateTime.Now.Day; i++)
        {
            DropDownList4.Items.Add(i.ToString("00"));
        }
    }

    protected void Button_Apply_Click(object sender, EventArgs e)
    {
        string applystart = DateTime.Now.Year + "-" + DropDownList1.SelectedValue + "-" + DropDownList2.SelectedValue;
        if ((DateTime.Now.Month > Convert.ToInt32(DropDownList1.SelectedValue)) || (DateTime.Now.Month == Convert.ToInt32(DropDownList1.SelectedValue) && DateTime.Now.Day > Convert.ToInt32(DropDownList2.SelectedValue)))
        {
            Response.Write("<script Language=JavaScript>alert('申请时间不规范，请检查.');</script>");
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        string applyend = DateTime.Now.Year + "-" + DropDownList3.SelectedValue + "-" + DropDownList4.SelectedValue;
        int daynum = 0;
        if (DropDownList1.SelectedValue == DropDownList3.SelectedValue)
        {
            /*申请时间在同一个月里*/
            daynum = Convert.ToInt32(DropDownList4.SelectedValue) - Convert.ToInt32(DropDownList2.SelectedValue) + 1;
        }
        else
        {
            /*申请时间在不同月里*/
            int tempsm = Convert.ToInt32(DropDownList1.SelectedValue);
            int tempem = Convert.ToInt32(DropDownList3.SelectedValue);
            if (tempsm >= tempem)
            {
                Response.Write("<script Language=JavaScript>alert('申请时间不规范，请检查.');</script>");
                Response.Write("<script>document.location=document.location;</script>");
                return;
            }
            daynum += MonthDay(tempsm) - Convert.ToInt32(DropDownList2.SelectedValue) + 1;
            for (int i = tempsm + 1; i < tempem; i++)
            {
                daynum += MonthDay(i);
            }
            daynum += Convert.ToInt32(DropDownList4.SelectedValue);
        }
        if (daynum < 1)
        {
            Response.Write("<script Language=JavaScript>alert('申请时间不规范，请检查.');</script>");
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        try
        {
            cmd = new SqlCommand(string.Format("insert into Apply(ApplyStaffID, ApplyType, ApplyReason, ApplyTime, ApplyStart, ApplyOff, ApplyAllDay, ApplyState) values('{0}', '{1}', '{2}', '{3}', '{4}', '{5}', {6}, '待审批')"
                , LoginUserStaffID, DropDownList_Item.SelectedValue.Trim(), TextBox_Reason.Text.Trim(), DateTime.Now.ToString(),
                applystart, applyend, daynum), cn); cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                cn.Close();
                GridView1.DataBind();
                Response.Write("<script Language=JavaScript>alert('项目申请成功,请等待审批处理!');</script>");
                Response.Write("<script>document.location=document.location;</script>");
            }
            else
            {
                cn.Close();
                Response.Write("<script Language=JavaScript>alert('系统出错,请联系管理员进行处理!');</script>");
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
        GridView1_Init();
    }

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        if (e.CommandName == "appback")
        {
            SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
            SqlCommand cmd = null;
            SqlDataReader dr = null;
            try
            {
                cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
                cmd = new SqlCommand(string.Format("select ApplyState from Apply where ApplyID = '{0}' ", e.CommandArgument), cn);
                cn.Open();
                dr = cmd.ExecuteReader();
                string thisitemstate = "";
                while (dr.Read())
                {
                    thisitemstate = dr.GetString(0);//通过cookie中的职工号来获取职工姓名
                }
                cn.Close();
                if (thisitemstate != "待审批")
                {
                    Response.Write("<script Language=JavaScript>alert('该项申请为不可撤销项.');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                    return;
                }
                cmd = new SqlCommand(string.Format("update Apply set ApplyState = '已撤销' where ApplyID = '{0}' ", e.CommandArgument), cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                {
                    Response.Write("<script Language=JavaScript>alert('你的申请撤销成功.');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                }
                else
                {
                    Response.Write("<script Language=JavaScript>alert('你的申请撤销失败.');</script>");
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
    }
}