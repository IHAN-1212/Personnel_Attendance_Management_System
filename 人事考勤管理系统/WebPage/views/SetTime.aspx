<%@ Page Language="C#" AutoEventWireup="true" CodeFile="SetTime.aspx.cs" Inherits="WebPage_views_SetTime" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link rel="stylesheet" href="../assets/css/layui.css" />
    <link rel="stylesheet" href="../assets/css/view.css" />
    <title></title>
    <style>
        #time {
            width: calc(100% - 20px);
            padding-left: 20px;
            padding-top: 10px;
            padding-bottom: 10px;
            height: 140px;
            background: #f2dede;
        }

            #time p {
                color: #c67676;
            }

        .appinput {
            border-width: 1px;
            border-style: solid;
            background-color: #fff;
            border-radius: 2px;
            width: calc(100% - 12px);
            padding-left: 10px;
            height: 38px;
        }

        .Btn {
            transition: all 1s;
            background-color: #1890ff;
        }

            .Btn:hover {
                transition: all 1s;
                background-color: #18b0ff;
            }
    </style>
</head>
<body class="layui-view-body">
    <div class="layui-content">
        <div class="layui-page-header">
            <div class="pagewrap">
                <span class="layui-breadcrumb">
                    <a>基于ASP.NET的人事考勤管理系统</a>
                    <a><cite>时间配置</cite></a>
                </span>
                <h2 class="title">时间配置</h2>
            </div>
        </div>
        <div class="layui-row">
            <div class="layui-card">
                <div class="layui-card-body">
                    <form id="form1" runat="server">
                        <div id="time">
                            <p>上班时间:</p>
                            <p>
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="StartingWorkTime" runat="server" Text="StartingWorkTime "></asp:Label>
                            </p>
                            <p>下班时间:</p>
                            <p>
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="EndingWorkTime" runat="server" Text="EndingWorkTime"></asp:Label>
                            </p>
                            <p>加班时间:</p>
                            <p>
                                &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="StartOverTime" runat="server" Text="StartOverTime"></asp:Label>
                            </p>
                        </div>
                        <br />
                        <table style="font-size: 16px; margin-left: 2%;">
                            <tr style="height: 40px;">
                                <td style="width: 100px;">上班时间:
                                </td>
                                <td>
                                    <asp:DropDownList ID="DropDownStartTime_Hours" runat="server" Width="72" Height="32" CssClass="appinput" Font-Size="16px">
                                        <asp:ListItem>06</asp:ListItem>
                                        <asp:ListItem>07</asp:ListItem>
                                        <asp:ListItem>08</asp:ListItem>
                                        <asp:ListItem>09</asp:ListItem>
                                        <asp:ListItem>10</asp:ListItem>
                                        <asp:ListItem>11</asp:ListItem>
                                        <asp:ListItem>12</asp:ListItem>
                                    </asp:DropDownList>
                                    &nbsp;:&nbsp;
                                    <asp:DropDownList ID="DropDownStartTime_Mins" runat="server" Width="72" Height="32" CssClass="appinput" Font-Size="16px">
                                        <asp:ListItem>00</asp:ListItem>
                                        <asp:ListItem>05</asp:ListItem>
                                        <asp:ListItem>10</asp:ListItem>
                                        <asp:ListItem>15</asp:ListItem>
                                        <asp:ListItem>20</asp:ListItem>
                                        <asp:ListItem>25</asp:ListItem>
                                        <asp:ListItem>30</asp:ListItem>
                                        <asp:ListItem>35</asp:ListItem>
                                        <asp:ListItem>40</asp:ListItem>
                                        <asp:ListItem>45</asp:ListItem>
                                        <asp:ListItem>50</asp:ListItem>
                                        <asp:ListItem>55</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr style="height: 40px;">
                                <td style="width: 100px;">下班时间:
                                </td>
                                <td>
                                    <asp:DropDownList ID="DropDownOffTime_Hours" runat="server" Width="72" Height="32" CssClass="appinput" Font-Size="16px">
                                        <asp:ListItem>13</asp:ListItem>
                                        <asp:ListItem>14</asp:ListItem>
                                        <asp:ListItem>15</asp:ListItem>
                                        <asp:ListItem>16</asp:ListItem>
                                        <asp:ListItem>17</asp:ListItem>
                                        <asp:ListItem>18</asp:ListItem>
                                        <asp:ListItem>19</asp:ListItem>
                                        <asp:ListItem>20</asp:ListItem>
                                    </asp:DropDownList>
                                    &nbsp;:&nbsp;
                                    <asp:DropDownList ID="DropDownOffTime_Mins" runat="server" Width="72" Height="32" CssClass="appinput" Font-Size="16px">
                                        <asp:ListItem>00</asp:ListItem>
                                        <asp:ListItem>05</asp:ListItem>
                                        <asp:ListItem>10</asp:ListItem>
                                        <asp:ListItem>15</asp:ListItem>
                                        <asp:ListItem>20</asp:ListItem>
                                        <asp:ListItem>25</asp:ListItem>
                                        <asp:ListItem>30</asp:ListItem>
                                        <asp:ListItem>35</asp:ListItem>
                                        <asp:ListItem>40</asp:ListItem>
                                        <asp:ListItem>45</asp:ListItem>
                                        <asp:ListItem>50</asp:ListItem>
                                        <asp:ListItem>55</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                            <tr style="height: 40px;">
                                <td style="width: 100px;">加班时间:
                                </td>
                                <td>
                                    <asp:DropDownList ID="DropDownStartOverTime_Hours" runat="server" Width="72" Height="32" CssClass="appinput" Font-Size="16px">
                                        <asp:ListItem>18</asp:ListItem>
                                        <asp:ListItem>19</asp:ListItem>
                                        <asp:ListItem>20</asp:ListItem>
                                        <asp:ListItem>21</asp:ListItem>
                                        <asp:ListItem>22</asp:ListItem>
                                        <asp:ListItem>23</asp:ListItem>
                                    </asp:DropDownList>
                                    &nbsp;:&nbsp;
                                    <asp:DropDownList ID="DropDownStartOverTime_Mins" runat="server" Width="72" Height="32" CssClass="appinput" Font-Size="16px">
                                        <asp:ListItem>00</asp:ListItem>
                                        <asp:ListItem>05</asp:ListItem>
                                        <asp:ListItem>10</asp:ListItem>
                                        <asp:ListItem>15</asp:ListItem>
                                        <asp:ListItem>20</asp:ListItem>
                                        <asp:ListItem>25</asp:ListItem>
                                        <asp:ListItem>30</asp:ListItem>
                                        <asp:ListItem>35</asp:ListItem>
                                        <asp:ListItem>40</asp:ListItem>
                                        <asp:ListItem>45</asp:ListItem>
                                        <asp:ListItem>50</asp:ListItem>
                                        <asp:ListItem>55</asp:ListItem>
                                    </asp:DropDownList>
                                </td>
                            </tr>
                        </table>
                        <br />
                        <asp:Button ID="Button_SetTime" runat="server" Text="设置时间" Height="38px" Width="425px" BorderColor="#1890FF" Font-Size="16px" ForeColor="White" BorderStyle="None" CssClass="Btn" OnClick="Button_SetTime_Click" />
                    </form>
                </div>
            </div>
        </div>
    </div>
    <script src="../assets/layui.all.js"></script>
</body>
</html>