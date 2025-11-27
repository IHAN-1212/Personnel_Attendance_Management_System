using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_views_Approval : System.Web.UI.Page
{
    private string LoginUserStaffID = null;

    protected void Page_Load(object sender, EventArgs e)
    {
        LoginUserStaffID = Request.Cookies["LoginUserStaffID"].Value;//获取cookie中的登录用户的职工号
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

    protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
    {
        SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr = null;
        if (e.CommandName == "agree")
        {
            //同意审批
            //修改申请表---添加考勤信息---更新
            //GridView1.Rows[Convert.ToInt32(e.CommandArgument)].Cells[0].Text.ToString();
            int rowIndex = ((GridViewRow)((Button)e.CommandSource).NamingContainer).RowIndex;
            string applyitem = ((Label)GridView1.Rows[rowIndex].FindControl("LableApplyType")).Text;
            //string a = GridView1.DataKeys[rowIndex][3].ToString();
            int days = Convert.ToDateTime(GridView1.Rows[rowIndex].Cells[3].Text.ToString() + " 00:00:00").Day;
            int daye = Convert.ToDateTime(GridView1.Rows[rowIndex].Cells[4].Text.ToString() + " 00:00:00").Day;
            int months = Convert.ToDateTime(GridView1.Rows[rowIndex].Cells[3].Text.ToString() + " 00:00:00").Month;
            int monthe = Convert.ToDateTime(GridView1.Rows[rowIndex].Cells[4].Text.ToString() + " 00:00:00").Month;
            try
            {
                cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
                cmd = new SqlCommand(string.Format("update Apply set ApproveStaffID = '{0}', ApproveTime = '{1}', ApproveResult = '通过审批',ApplyState = '已审批' where ApplyID = '{2}'", LoginUserStaffID, DateTime.Now.ToString(), e.CommandArgument), cn);
                cn.Open();
                cmd.ExecuteNonQuery();
                cn.Close();
                //添加考勤信息
                if (months == monthe)
                {
                    //请假/出差时间在同月份
                    for (int i = days; i <= daye; i++)
                    {
                        string forDate = string.Format("{0}-{1}-{2}", DateTime.Now.Year, months, i);
                        if (i == DateTime.Now.Day && months == DateTime.Now.Month)
                        {
                            //输入判断
                            cmd = new SqlCommand(string.Format("update Attendance set AttendanceState = '{0}' where StaffID = (select ApplyStaffID from Apply where ApplyID = '{1}') and AttendanceDate = '{2}'", applyitem, e.CommandArgument, forDate), cn);
                        }
                        else
                        {
                            cmd = new SqlCommand(string.Format("insert into Attendance(AttendanceDate,StaffID,AttendanceState) values('{0}',(select ApplyStaffID from Apply where ApplyID = '{1}'),'{2}')", forDate, e.CommandArgument, applyitem), cn);
                        }
                        cn.Open();
                        cmd.ExecuteNonQuery();
                        cn.Close();
                    }
                }
                else
                {
                    for (int i = days; i <= MonthDay(months); i++)
                    {
                        //本月份记录
                        string forDate = string.Format("{0}-{1}-{2}", DateTime.Now.Year, months, i);
                        cmd = new SqlCommand(string.Format("insert into Attendance(AttendanceDate,StaffID,AttendanceState) values('{0}',(select ApplyStaffID from Apply where ApplyID = '{1}'),'{2}')", forDate, e.CommandArgument, applyitem), cn);
                        cn.Open();
                        cmd.ExecuteNonQuery();
                        cn.Close();
                    }
                    for (int j = months + 1; j < monthe; j++)
                    {
                        //中间月份
                        for (int i = 1; i <= MonthDay(j); i++)
                        {
                            string forDate = string.Format("{0}-{1}-{2}", DateTime.Now.Year, j, i);
                            cmd = new SqlCommand(string.Format("insert into Attendance(AttendanceDate,StaffID,AttendanceState) values('{0}',(select ApplyStaffID from Apply where ApplyID = '{1}'),'{2}')", forDate, e.CommandArgument, applyitem), cn);
                            cn.Open();
                            cmd.ExecuteNonQuery();
                            cn.Close();
                        }
                    }
                    for (int i = 1; i < daye; i++)
                    {
                        //最后一个月份记录
                        string forDate = string.Format("{0}-{1}-{2}", DateTime.Now.Year, monthe, i);
                        cmd = new SqlCommand(string.Format("insert into Attendance(AttendanceDate,StaffID,AttendanceState) values('{0}',(select ApplyStaffID from Apply where ApplyID = '{1}'),'{2}')", forDate, e.CommandArgument, applyitem), cn);
                        cn.Open();
                        cmd.ExecuteNonQuery();
                        cn.Close();
                    }
                }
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
        else if (e.CommandName == "refuse")
        {
            //int index = Convert.ToInt32(e.CommandArgument);//获取index的值
            //string id = GridView1.Rows[index].Cells[0].Text.ToString();//获取数据
            //修改申请表---更新
            try
            {
                cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
                cmd = new SqlCommand(string.Format("update Apply set ApproveStaffID = '{0}', ApproveTime = '{1}', ApproveResult = '拒绝审批', ApplyState = '已审批' where ApplyID = '{2}'", LoginUserStaffID, DateTime.Now.ToString(), e.CommandArgument), cn);
                cn.Open();
                cmd.ExecuteNonQuery();
                cmd.Dispose();
                cn.Close();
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
    }
}