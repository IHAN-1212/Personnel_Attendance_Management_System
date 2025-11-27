using System;
using System.Collections;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Drawing;
using System.Drawing.Imaging;
using System.IO;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class WebPage_views_Statistics_Statistics_Copy : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        CreateImage();
    }

    protected int SqlServerCountQuery(string cmdtext)
    {
        int result = 0;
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
                        result = dr.GetInt32(0);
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

    private void CreateImage()
    {
        int Total = 0;//企业总人数
        int Attended = 0;//已签到人数
        int Leave = 0;//请假人数
        int Trip = 0;//出差人数
        string[] ChartDataArray =
        {
            "select count(*) from Office where InState = '在岗' ",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and a.StaffID = o.StaffID ",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and AttendanceState = '请假' and a.StaffID = o.StaffID ",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and StartTime is not null and AttendanceState = '出差' and a.StaffID = o.StaffID ",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and AttendanceState = '请假' and a.StaffID = o.StaffID ",
            "select count(*) from Attendance as a, Office as o  where AttendanceDate = CONVERT(varchar(12) , getdate(), 112 ) and AttendanceState = '出差' and a.StaffID = o.StaffID ",
        };
        Total = SqlServerCountQuery(ChartDataArray[0]);
        Attended = Convert.ToInt32(SqlServerCountQuery(ChartDataArray[1])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[2])) - Convert.ToInt32(SqlServerCountQuery(ChartDataArray[3]));
        Leave = SqlServerCountQuery(ChartDataArray[4]);
        Trip = SqlServerCountQuery(ChartDataArray[5]);
        int width = 250;//背景宽度
        int height = 250;//背景高度
        int pier = 250;//饼图直径
        Rectangle pierect = new Rectangle(0, 0, pier, pier);//创建一个饼图实例
        //颜色
        ArrayList colors = new ArrayList();
        colors.Add(new SolidBrush(Color.FromArgb(159, 224, 128)));
        colors.Add(new SolidBrush(Color.FromArgb(255, 122, 122)));
        colors.Add(new SolidBrush(Color.FromArgb(92, 123, 217)));
        colors.Add(new SolidBrush(Color.FromArgb(255, 220, 96)));
        //创建一个bitmap实例
        Bitmap BitmapTemp = new Bitmap(width, height);
        Graphics GraphTemp = Graphics.FromImage(BitmapTemp);
        //画一个白色背景
        GraphTemp.FillRectangle(new SolidBrush(Color.White), 0, 0, width, height);
        float currentdegree = -90;//开始绘画的角度
        //画已打卡人数
        GraphTemp.FillPie((SolidBrush)colors[0], pierect, currentdegree, Convert.ToSingle(Attended) / Total * 360);
        currentdegree += Convert.ToSingle(Attended) / Total * 360;
        //画请假人数
        GraphTemp.FillPie((SolidBrush)colors[2], pierect, currentdegree, Convert.ToSingle(Leave) / Total * 360);
        currentdegree += Convert.ToSingle(Leave) / Total * 360;
        //画出差人数
        GraphTemp.FillPie((SolidBrush)colors[3], pierect, currentdegree, Convert.ToSingle(Trip) / Total * 360);
        currentdegree += Convert.ToSingle(Trip) / Total * 360;
        //画未打卡数饼状图
        GraphTemp.FillPie((SolidBrush)colors[1], pierect, currentdegree, Convert.ToSingle(Total - Attended - Leave - Trip) / Total * 360);
        currentdegree += Convert.ToSingle(Total - Attended - Leave - Trip) / Total * 360;
        //将图像保存到指定流
        MemoryStream ms = new MemoryStream();
        BitmapTemp.Save(ms, ImageFormat.Bmp);
        Response.ClearContent();
        Response.ContentType = "image/Bmp";
        Response.BinaryWrite(ms.ToArray());
        //销毁对象释放内存
        GraphTemp.Dispose();
        BitmapTemp.Dispose();
    }
}