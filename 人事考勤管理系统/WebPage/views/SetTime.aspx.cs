using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_views_SetTime : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)//每+判断导致失效
        {
            SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
            SqlCommand cmd = null;
            SqlDataReader dr = null;
            try
            {
                cmd = new SqlCommand("select * from TimeSet", cn);
                cn.Open();
                dr = cmd.ExecuteReader();
                while (dr.Read())
                {
                    StartingWorkTime.Text = dr.GetTimeSpan(0).ToString();
                    DropDownStartTime_Hours.SelectedValue = dr.GetTimeSpan(0).Hours.ToString("00");
                    DropDownStartTime_Mins.SelectedValue = dr.GetTimeSpan(0).Minutes.ToString("00");
                    EndingWorkTime.Text = dr.GetTimeSpan(1).ToString();
                    DropDownOffTime_Hours.SelectedValue = dr.GetTimeSpan(1).Hours.ToString("00");
                    DropDownOffTime_Mins.SelectedValue = dr.GetTimeSpan(1).Minutes.ToString("00");
                    StartOverTime.Text = dr.GetTimeSpan(2).ToString();
                    DropDownStartOverTime_Hours.SelectedValue = dr.GetTimeSpan(2).Hours.ToString("00");
                    DropDownStartOverTime_Mins.SelectedValue = dr.GetTimeSpan(2).Minutes.ToString("00");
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
        }
    }

    protected void Button_SetTime_Click(object sender, EventArgs e)
    {
        SqlConnection cn = new SqlConnection(System.Configuration.ConfigurationManager.ConnectionStrings["ConnectionString"].ToString());
        SqlCommand cmd = null;
        SqlDataReader dr = null;
        string NewStartTime = DropDownStartTime_Hours.SelectedValue + ":" + DropDownStartTime_Mins.SelectedValue;
        string NewOffTime = DropDownOffTime_Hours.SelectedValue + ":" + DropDownOffTime_Mins.SelectedValue;
        string NewStratOverTime = DropDownStartOverTime_Hours.SelectedValue + ":" + DropDownStartOverTime_Mins.SelectedValue;
        try
        {
            cmd = new SqlCommand(string.Format("update TimeSet set StartTime='{0}',OffTime='{1}',StartOverTime='{2}'", NewStartTime, NewOffTime, NewStratOverTime), cn);
            cn.Open();
            if (Convert.ToInt32(cmd.ExecuteNonQuery()) > 0)
            {
                Response.Write("<script Language=JavaScript>alert('时间设置成功!');</script>");
                Response.Write("<script>document.location=document.location;</script>");
            }
            else
            {
                Response.Write("<script Language=JavaScript>alert('时间设置失败!');</script>");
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