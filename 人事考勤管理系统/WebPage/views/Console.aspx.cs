using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_views_Console : System.Web.UI.Page
{
    private string LoginUserStaffID = "";
    private string LoginUserDeptID = "1000";

    protected void Page_Load(object sender, EventArgs e)
    {
        LabelHYear1.Text = DateTime.Now.Year.ToString();
        LabelHMonth1.Text = DateTime.Now.Month.ToString();
        LabelHDay1.Text = DateTime.Now.Day.ToString();
        LabelHYear2.Text = DateTime.Now.Year.ToString();
        LabelHMonth2.Text = DateTime.Now.Month.ToString();
        LabelHDay2.Text = DateTime.Now.Day.ToString();
        if (Request.Cookies["LoginUserStaffID"] == null || Request.Cookies["LoginUserPower"] == null)
            Response.Redirect("~/WebPage/Login.aspx");//判断是否非正常登录，非正常登录则返回登录页
        LoginUserStaffID = Request.Cookies["LoginUserStaffID"].Value;//获取cookie中的登录用户的职工号
        string LoginUserPower = Request.Cookies["LoginUserPower"].Value;//获取cookie中的登录用户的系统操作权限
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr = null;
        try
        {
            cmd = new SqlCommand(string.Format("select DeptID from Office where StaffID = '{0}'", LoginUserStaffID), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                LoginUserDeptID = dr.GetInt32(0).ToString();
                HttpCookie cookie = new HttpCookie("LoginUserDeptID");
                Response.Cookies["LoginUserDeptID"].Value = LoginUserDeptID;
                Response.Cookies["LoginUserDeptID"].Expires = DateTime.MinValue;
            }
            cn.Close();
            cmd = new SqlCommand(string.Format("select DeptName from Department where DeptID = '{0}'", LoginUserDeptID), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                LabelHDept.Text = dr.GetString(0);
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
        BlockData_Init();
        ChartData_Init();
        if (LoginUserPower == "d")
        {
            conf_CQ.Visible = false;
            conf_CS.Visible = false;
            conf_CQV.Visible = false;
            conf_CSV.Visible = false;
        }
    }

    protected void BlockData_Init()
    {
        string[] BlockDataArray =
        {
            "select count(*) from Office where InState = '在岗'",
            "select count(*) from Office",
            "select count(*) from Department where DeptState='on'",
            "select count(*) from Department",
            "select count(*) from Post where PostState='on'",
            "select count(*) from Post",
            "select count(*) from Apply where ApplyState = '待审批'",
            "select count(*) from Apply where ApplyState != '已撤销'",
        };
        LabelStaffOn.Text = SqlServerCountQuery(BlockDataArray[0]);
        LabelStaffAll.Text = SqlServerCountQuery(BlockDataArray[1]);
        LabelDeptOn.Text = SqlServerCountQuery(BlockDataArray[2]);
        LabelDeptAll.Text = SqlServerCountQuery(BlockDataArray[3]);
        LabelPostOn.Text = SqlServerCountQuery(BlockDataArray[4]);
        LabelPostAll.Text = SqlServerCountQuery(BlockDataArray[5]);
        LabelApprove.Text = SqlServerCountQuery(BlockDataArray[6]);
        LabelApply.Text = SqlServerCountQuery(BlockDataArray[7]);
    }

    protected void ChartData_Init()
    {
        string[] ChartDataArray =
        {
            "select count(*) from Office where InState = '在岗' and DeptID='"+LoginUserDeptID+"'",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and a.StaffID = o.StaffID and o.DeptID = '"+LoginUserDeptID+"'",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and a.StaffID = o.StaffID and o.DeptID = '"+LoginUserDeptID+"' and AttendanceState = '请假'",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and a.StaffID = o.StaffID and o.DeptID = '"+LoginUserDeptID+"' and AttendanceState = '出差'",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and AttendanceState = '请假' and a.StaffID = o.StaffID and o.DeptID = '"+LoginUserDeptID+"'",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and AttendanceState = '出差' and a.StaffID = o.StaffID and o.DeptID = '"+LoginUserDeptID+"'",
            "select count(*) from Office where InState = '在岗'",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and a.StaffID = o.StaffID ",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and a.StaffID = o.StaffID and AttendanceState = '请假'",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and a.StaffID = o.StaffID and AttendanceState = '出差'",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and AttendanceState = '请假' and a.StaffID = o.StaffID ",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and AttendanceState = '出差' and a.StaffID = o.StaffID ",
        };
        ChartDeptall.Text = (Convert.ToInt32(SqlServerCountQuery(ChartDataArray[0])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[1])) + Convert.ToInt32(SqlServerCountQuery(ChartDataArray[2])) + Convert.ToInt32(SqlServerCountQuery(ChartDataArray[3])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[4])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[5]))).ToString();
        ChartDepted.Text = (Convert.ToInt32(SqlServerCountQuery(ChartDataArray[1])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[2])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[3]))).ToString();
        ChartDeptend1.Text = SqlServerCountQuery(ChartDataArray[4]);
        ChartDeptend2.Text = SqlServerCountQuery(ChartDataArray[5]);

        ChartCopyall.Text = (Convert.ToInt32(SqlServerCountQuery(ChartDataArray[6])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[7])) + Convert.ToInt32(SqlServerCountQuery(ChartDataArray[8])) + Convert.ToInt32(SqlServerCountQuery(ChartDataArray[9])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[10])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[11]))).ToString();
        ChartCopyed.Text = (Convert.ToInt32(SqlServerCountQuery(ChartDataArray[7])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[8])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[9]))).ToString();
        ChartCopyend1.Text = SqlServerCountQuery(ChartDataArray[10]);
        ChartCopyend2.Text = SqlServerCountQuery(ChartDataArray[11]);
    }

    protected string SqlServerCountQuery(string cmdtext)
    {
        string result = "";
        using (SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString()))
        {
            using (SqlCommand cmd = new SqlCommand(cmdtext, cn))
            {
                try
                {
                    cn.Open();
                    SqlDataReader dr = cmd.ExecuteReader();
                    while (dr.Read())
                    {
                        result = dr.GetInt32(0).ToString();
                    }
                }
                catch (Exception ex)
                {
                    Response.Write(string.Format("<script language=javascript>alert('{0}');</script>", ex.Message));
                    Response.Write("<script>document.location=document.location;</script>");
                }
                finally
                {
                    cn.Close();
                    cmd.Dispose();
                }
            }
        }
        return result;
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

    protected void Btn_AttendanceResearch_ServerClick(object sender, EventArgs e)
    {
        GridView1.DataSource = null;
        GridView1.DataBind();
        SqlConnection cndeptquery = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmddeptquery = new SqlCommand(string.Format("select StaffID from Office where DeptID='{0}'", DropDownListDeptQuery.SelectedValue), cndeptquery);
        cndeptquery.Open();
        SqlDataReader drdeptquery = cmddeptquery.ExecuteReader();
        while (drdeptquery.Read())
        {
            string staffidtemp = drdeptquery.GetString(0).Trim();
            string staffnametemp = "";
            SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
            SqlCommand cmd = null;
            SqlDataReader dr;
            string DeptQueryID = DropDownListDeptQuery.SelectedValue;
            string selectyear = DropDownListYear.SelectedValue;
            string selectmonth = DropDownListMonth.SelectedValue;
            string selectdate = selectyear + "-" + selectmonth;
            cmd = new SqlCommand(string.Format("select StaffName from Staff where StaffID = '{0}'", staffidtemp), cn);
            cn.Open();
            dr = cmd.ExecuteReader();
            while (dr.Read())
            {
                staffnametemp = dr.GetString(0);
            }
            cn.Close();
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

                cmd = new SqlCommand(string.Format("select OverTime,AttendanceState from Attendance where StaffID='{0}'and DATEPART(yyyy,AttendanceDate)='{1}'", staffidtemp, selectyear), cn);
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
                DataTable dt = ReadGridView();
                DataRow row = dt.NewRow();
                row.ItemArray = new object[] { staffidtemp, staffnametemp, AttendanceDay, Nullity, Normal, neglect_work, TimesLate, TimesLeave, LeaveDays, TripDays, StatisticsOvertime };
                dt.Rows.InsertAt(row, 0);
                dt.AcceptChanges();
                this.GridView1.DataSource = dt;
                this.GridView1.DataBind();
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

                cmd = new SqlCommand(string.Format("select OverTime,AttendanceState from Attendance where StaffID='{0}'and DATEPART(m,AttendanceDate)='{1}' and DATEPART(yyyy,AttendanceDate)='{2}'", staffidtemp, selectmonth, selectyear), cn);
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
                DataTable dt = ReadGridView();
                DataRow row = dt.NewRow();
                row.ItemArray = new object[] { staffidtemp, staffnametemp, AttendanceDay, Nullity, Normal, neglect_work, TimesLate, TimesLeave, LeaveDays, TripDays, StatisticsOvertime };
                dt.Rows.InsertAt(row, 0);
                dt.AcceptChanges();
                this.GridView1.DataSource = dt;
                this.GridView1.DataBind();
            }

            if (cn.State == ConnectionState.Open) cn.Close();
            cmd.Dispose();
        }
    }

    private DataTable ReadGridView()
    {
        DataTable dt = new DataTable();
        DataRow dr;
        dt.Columns.Add(new DataColumn("员工编号", typeof(string)));
        dt.Columns.Add(new DataColumn("员工姓名", typeof(string)));
        dt.Columns.Add(new DataColumn("考勤天数", typeof(string)));
        dt.Columns.Add(new DataColumn("无效考勤天数", typeof(string)));
        dt.Columns.Add(new DataColumn("正常上班天数", typeof(string)));
        dt.Columns.Add(new DataColumn("旷工天数", typeof(string)));
        dt.Columns.Add(new DataColumn("迟到次数", typeof(string)));
        dt.Columns.Add(new DataColumn("早退次数", typeof(string)));
        dt.Columns.Add(new DataColumn("请假天数", typeof(string)));
        dt.Columns.Add(new DataColumn("出差天数", typeof(string)));
        dt.Columns.Add(new DataColumn("加班总时长", typeof(string)));
        for (int i = 0; i < this.GridView1.Rows.Count; i++)
        {
            dr = dt.NewRow();
            dr[0] = this.GridView1.Rows[i].Cells[0].Text.Trim();
            dr[1] = this.GridView1.Rows[i].Cells[1].Text.Trim();
            dr[2] = this.GridView1.Rows[i].Cells[2].Text.Trim();
            dr[3] = this.GridView1.Rows[i].Cells[3].Text.Trim();
            dr[4] = this.GridView1.Rows[i].Cells[4].Text.Trim();
            dr[5] = this.GridView1.Rows[i].Cells[5].Text.Trim();
            dr[6] = this.GridView1.Rows[i].Cells[6].Text.Trim();
            dr[7] = this.GridView1.Rows[i].Cells[7].Text.Trim();
            dr[8] = this.GridView1.Rows[i].Cells[8].Text.Trim();
            dr[9] = this.GridView1.Rows[i].Cells[9].Text.Trim();
            dr[10] = this.GridView1.Rows[i].Cells[10].Text.Trim();
            dt.Rows.Add(dr);
        }
        return dt;
    }
}