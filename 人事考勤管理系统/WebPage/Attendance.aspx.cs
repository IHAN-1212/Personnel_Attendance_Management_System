using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_Attendance : System.Web.UI.Page
{
    private string LoginUserStaffID = null;
    private string AttendDate = null;
    private string EmType = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        AttendDate = DateTime.Now.Year.ToString() + "-" + DateTime.Now.Month.ToString() + "-" + DateTime.Now.Day.ToString();//获取当日时间
        LabelDate.Text = DateTime.Now.Month.ToString("00") + "月" + DateTime.Now.Day.ToString("00") + "日";
        if (Request.Cookies["LoginUserStaffID"] == null || Request.Cookies["LoginUserPower"] == null)
            Response.Redirect("~/WebPage/Login.aspx");//判断是否非正常登录，非正常登录则返回登录页
        LoginUserStaffID = Request.Cookies["LoginUserStaffID"].Value;//获取cookie中的登录用户的职工号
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
            cmd = new SqlCommand("select * from TimeSet", cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                StartingWorkTime.Text = dr.GetTimeSpan(0).ToString();
                EndingWorkTime.Text = dr.GetTimeSpan(1).ToString();
                StartOverTime.Text = dr.GetTimeSpan(2).ToString();
            }
            cn.Close();
            RefreshRecord();
            cmd = new SqlCommand(string.Format("select EmType from Office where StaffID ='{0}'", LoginUserStaffID), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                EmType = dr.GetString(0);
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
    }

    protected void RefreshRecord()
    {
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = new SqlCommand(string.Format("select * from Attendance where StaffID='{0}' and AttendanceDate='{1}'", LoginUserStaffID, AttendDate), cn);
        cn.Open();
        SqlDataReader dr = cmd.ExecuteReader();
        while (dr.Read())
        {
            LabelStartTime.Text = dr.IsDBNull(3) == true ? "--:--:--" : dr.GetTimeSpan(3).ToString().Trim();
            LabelStartStatus.Text = dr.IsDBNull(3) == true ? "未打卡" : "已打卡";
            LabelEndTime.Text = dr.IsDBNull(4) == true ? "--:--:--" : dr.GetTimeSpan(4).ToString().Trim();
            LabelEndStatus.Text = dr.IsDBNull(4) == true ? "未打卡" : "已打卡";
        }
    }

    protected void AttendanceStart(object sender, EventArgs e)
    {
        if (LabelStartStatus.Text == "已打卡")
        {
            Response.Write(string.Format("<script Language=JavaScript>alert('你今天已经进行了上班打卡了！');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        else
        {
            SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
            try
            {
                SqlCommand cmd = new SqlCommand(string.Format("update Attendance set StartTime = '{0}' where StaffID = '{1}' and AttendanceDate = '{2}'", DateTime.Now.ToString().Split(' ')[1], LoginUserStaffID, AttendDate), cn);
                cn.Open();
                if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
                {
                    RefreshRecord();
                    Response.Write("<script Language=JavaScript>alert('上班打卡成功!');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                }
                else
                {
                    Response.Write("<script Language=JavaScript>alert('上班打卡失败!');</script>");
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
    }

    protected void AttendanceEnd(object sender, EventArgs e)
    {
        if (LabelStartStatus.Text == "未打卡")
        {
            Response.Write(string.Format("<script Language=JavaScript>alert('你今天还未进行上班打卡！');</script>"));
            Response.Write("<script>document.location=document.location;</script>");
            return;
        }
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = new SqlCommand(string.Format("update Attendance set OffTime = '{0}' where StaffID = '{1}' and AttendanceDate = '{2}'", DateTime.Now.ToString().Split(' ')[1], LoginUserStaffID, AttendDate), cn);
        cn.Open();
        if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
        {
            RefreshRecord();
            Response.Write("<script Language=JavaScript>alert('下班签退成功!');</script>");
            Response.Write("<script>document.location=document.location;</script>");
            cn.Close();

            DateTime OfficeStartTime = Convert.ToDateTime(StartingWorkTime.Text);//企业上班时间
            DateTime OfficeOffTime = Convert.ToDateTime(EndingWorkTime.Text);//企业下班时间
            DateTime temptime = Convert.ToDateTime(StartOverTime.Text);//企业加班开始时间点
            string status = "";
            TimeSpan overtime = TimeSpan.Zero;
            DateTime StaffStartTime;
            DateTime StaffOffTime;
            cmd = new SqlCommand(string.Format("select * from Attendance where StaffID='{0}' and AttendanceDate='{1}'", LoginUserStaffID, AttendDate), cn);
            cn.Open();
            SqlDataReader dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                StaffStartTime = Convert.ToDateTime(dr.GetTimeSpan(3).ToString().Trim());
                StaffOffTime = Convert.ToDateTime(dr.GetTimeSpan(4).ToString().Trim());
                if (EmType == "1")
                {
                    if (OfficeStartTime < StaffStartTime) status += "迟到-";
                    if (OfficeOffTime > StaffOffTime) status += "早退-";
                    if (status == "") status = "正常";
                    if (status[status.Length - 1] == '-')
                    {
                        status = status.Remove(status.Length - 1);
                    }

                    if ((StaffOffTime > temptime) && (StaffStartTime < OfficeStartTime))
                    {
                        overtime = StaffOffTime - temptime;
                    }
                    else
                    {
                        overtime = TimeSpan.Zero;
                    }
                }
                else if (EmType == "2")
                {
                    overtime = StaffOffTime - StaffStartTime;
                    status = "计时工作制";
                }
                else
                {
                    Response.Write("<script Language=JavaScript>alert('员工工作制出错.');</script>");
                    Response.Write("<script>document.location=document.location;</script>");
                }
            }
            cn.Close();
            cmd = new SqlCommand(string.Format("update Attendance set AttendanceState = '{0}',OverTime = '{1}' where StaffID = '{2}' and AttendanceDate = '{3}'", status, overtime.ToString(), LoginUserStaffID, AttendDate), cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                cn.Close();
            }
            else
            {
                Response.Write("<script Language=JavaScript>alert('全天工作状态计算出错。');</script>");
                Response.Write("<script>document.location=document.location;</script>");
            }
        }
        else
        {
            Response.Write("<script Language=JavaScript>alert('下班签退失败!');</script>");
            Response.Write("<script>document.location=document.location;</script>");
        }
    }

    protected void DropDownListYear_Init(object sender, EventArgs e)
    {
        DropDownListYear.Items.Clear();
        for (int i = DateTime.Now.Year; i > DateTime.Now.Year - 3; i--)
        {
            DropDownListYear.Items.Add(i.ToString("0000"));
        }
    }

    protected void DropDownListMonth_Init(object sender, EventArgs e)
    {
        DropDownListMonth.Items.Clear();
        for (int i = DateTime.Now.Month; i <= 12; i++)
        {
            DropDownListMonth.Items.Add(i.ToString("00"));
        }
        for (int i = 1; i < DateTime.Now.Month; i++)
        {
            DropDownListMonth.Items.Add(i.ToString("00"));
        }
    }

    protected void DropDownListDay_Init(object sender, EventArgs e)
    {
        DropDownListDay.Items.Clear();
        for (int i = DateTime.Now.Day; i <= MonthDay(Convert.ToInt32(DropDownListMonth.SelectedValue)); i++)
        {
            DropDownListDay.Items.Add(i.ToString("00"));
        }
        for (int i = 1; i < DateTime.Now.Day; i++)
        {
            DropDownListDay.Items.Add(i.ToString("00"));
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

    protected void DropDownListMonth_SelectedIndexChanged(object sender, EventArgs e)
    {
        DropDownListDay.Items.Clear();
        for (int i = 1; i <= MonthDay(Convert.ToInt32(DropDownListMonth.SelectedValue)); i++)
        {
            DropDownListDay.Items.Add(i.ToString("00"));
        }
    }

    protected void Btn_AttendanceResearch_ServerClick(object sender, EventArgs e)
    {
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr;
        string selectyear = DropDownListYear.SelectedValue;
        string selectmonth = DropDownListMonth.SelectedValue;
        string selectday = DropDownListDay.SelectedValue;
        string selectdate = selectyear + "-" + selectmonth + "-" + selectday;
        AttendanceResearchView.Text = "无记录.";
        if (CheckBox_YearResearch.Checked == true)
        {
            //按年查询个人考勤记录
            int AttendanceDay = 0;//考勤天数
            int TimesLate = 0;//迟到次数
            int TimesLeave = 0;//早退次数
            int Normal = 0;//正常上下班次数
            int LeaveDays = 0;//请假天数
            int TripDays = 0;//出差天数
            int Nullity = 0;//无效考勤天数
            TimeSpan StatisticsOvertime = TimeSpan.Zero;//加班总时长

            cmd = new SqlCommand(string.Format("select OverTime,AttendanceState from Attendance where StaffID='{0}'and DATEPART(yyyy,AttendanceDate)='{1}'", LoginUserStaffID, selectyear), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                if (dr.IsDBNull(1))
                {
                    Nullity++;
                    continue;
                }
                else
                {
                    AttendanceDay++;
                }
                if (!dr.IsDBNull(0))
                {
                    StatisticsOvertime += dr.GetTimeSpan(0);
                }
                string tempAttendanceState = dr.GetString(1);
                string[] tempAttendanceStateArray = tempAttendanceState.Split('-');
                for (int t = 0; t < tempAttendanceStateArray.Length; t++)
                {
                    if (tempAttendanceStateArray[t] == "正常")
                    {
                        Normal++;
                    }
                    else if (tempAttendanceStateArray[t] == "出差")
                    {
                        TripDays++;
                    }
                    else if (tempAttendanceStateArray[t] == "请假")
                    {
                        LeaveDays++;
                    }
                    else if (tempAttendanceStateArray[t] == "迟到")
                    {
                        TimesLate++;
                    }
                    else if (tempAttendanceStateArray[t] == "早退")
                    {
                        TimesLeave++;
                    }
                }
            }
            int neglect_work = (Convert.ToInt32(selectyear) % 4 == 0 && Convert.ToInt32(selectyear) % 100 != 0 || Convert.ToInt32(selectyear) % 400 == 0) ? 366 : 365 - AttendanceDay;
            AttendanceResearchView.Text = string.Format("{0} 年个人考勤统计\n有效考勤天数:{1}.\t\t无效考勤天数:{2}.\t\t旷工天数:{3}.\n正常上班天数: {4}.\t\t请假天数: {5}.\t\t出差天数: {6}.\n" +
                "迟到次数: {7}.\t\t早退次数: {8}.\n加班总时长: {9}.", selectyear, AttendanceDay, Nullity, neglect_work, Normal, LeaveDays, TripDays, TimesLate, TimesLeave, StatisticsOvertime);
            cn.Close();
        }
        else if (CheckBox_MonthResearch.Checked == true)
        {
            //按月查询个人考勤记录
            int AttendanceDay = 0;//考勤天数
            int TimesLate = 0;//迟到次数
            int TimesLeave = 0;//早退次数
            int Normal = 0;//正常上下班次数
            int LeaveDays = 0;//请假天数
            int TripDays = 0;//出差天数
            int Nullity = 0;//无效考勤天数
            TimeSpan StatisticsOvertime = TimeSpan.Zero;//加班总时长

            cmd = new SqlCommand(string.Format("select OverTime,AttendanceState from Attendance where StaffID='{0}'and DATEPART(m,AttendanceDate)='{1}' and DATEPART(yyyy,AttendanceDate)='{2}'", LoginUserStaffID, selectmonth, selectyear), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                if (dr.IsDBNull(1))
                {
                    Nullity++;
                    continue;
                }
                else
                {
                    AttendanceDay++;
                }
                if (!dr.IsDBNull(0))
                {
                    StatisticsOvertime += dr.GetTimeSpan(0);
                }
                string tempAttendanceState = dr.GetString(1);
                string[] tempAttendanceStateArray = tempAttendanceState.Split('-');
                for (int t = 0; t < tempAttendanceStateArray.Length; t++)
                {
                    if (tempAttendanceStateArray[t] == "正常")
                    {
                        Normal++;
                    }
                    else if (tempAttendanceStateArray[t] == "出差")
                    {
                        TripDays++;
                    }
                    else if (tempAttendanceStateArray[t] == "请假")
                    {
                        LeaveDays++;
                    }
                    else if (tempAttendanceStateArray[t] == "迟到")
                    {
                        TimesLate++;
                    }
                    else if (tempAttendanceStateArray[t] == "早退")
                    {
                        TimesLeave++;
                    }
                }
            }
            int neglect_work = MonthDay(Convert.ToInt32(selectmonth)) - AttendanceDay;
            AttendanceResearchView.Text = string.Format("{0} 年 {1} 月个人考勤统计\n有效考勤天数:{2}.\t\t无效考勤天数:{3}.\t\t旷工天数:{4}.\n正常上班天数: {5}.\t\t请假天数: {6}.\t\t出差天数: {7}.\n" +
                "迟到次数: {8}.\t\t早退次数: {9}.\n加班总时长: {10}.", selectyear, selectmonth, AttendanceDay, Nullity, neglect_work, Normal, LeaveDays, TripDays, TimesLate, TimesLeave, StatisticsOvertime);
            cn.Close();
        }
        else
        {
            //按日查询个人考勤记录
            cmd = new SqlCommand(string.Format("select * from Attendance where StaffID='{0}'and AttendanceDate='{1}'", LoginUserStaffID, selectdate), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                if (dr.IsDBNull(6))
                {
                    continue;
                }
                AttendanceResearchView.Text =
                "日期:" + dr.GetDateTime(1).ToString("yyyy-MM-dd") + "\t\t考勤状态:" + dr.GetString(6) +
                "\n上班时间:" + dr.GetTimeSpan(3).ToString() + "\t\t下班时间:" + dr.GetTimeSpan(4).ToString() + "\t\t加班时长:" + dr.GetTimeSpan(5).ToString();
            }
            cn.Close();
        }
    }
}