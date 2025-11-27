<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Attendance.aspx.cs" Inherits="WebPage_Attendance" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>基于ASP.NET的人事考勤管理系统</title>
    <link rel="shortcut icon" href="../Shared/Images/logo.png" type="image/x-icon" />
    <link rel="stylesheet" href="assets/css/layui.css" />
    <link rel="stylesheet" href="assets/css/view.css" />
    <style type="text/css">
        * {
            margin: 0px;
            padding: 0px;
        }

        body {
            background: #f0f2f5;
        }

        #content {
            width: 100%;
            height: auto;
            min-height: calc(100vh - 8px - 64px);
        }

        #title {
            width: 75%;
            height: 36px;
            line-height: 36px;
            font-size: 14px;
            margin: 0 auto;
            border-bottom: 1px solid #cccccc;
        }

        #time {
            width: calc(100% - 20px);
            padding-left: 20px;
            padding-top: 10px;
            height: 140px;
            background: #f2dede;
        }

            #time p {
                color: #c67676;
            }

        #record {
            width: 100%;
            height: 120px;
        }

        #attendance {
            width: 75%;
        }

            #attendance font {
                font-size: 20px;
                font-weight: 500;
            }

        #Btn_Start {
            text-decoration: none;
            width: 256px;
            height: 110px;
            cursor: pointer;
            padding-top: 18px;
            text-align: center;
            margin-right: 5px;
            display: inline-block;
            float: left;
            transition: all 2s;
            color: rgba(255,255,255,0.8);
            background: rgba(40,183,121,0.7);
        }

            #Btn_Start:hover {
                color: white;
                transition: all 2s;
                background: rgba(40,183,121,0.95);
            }

        #Btn_End {
            text-decoration: none;
            width: 256px;
            height: 110px;
            cursor: pointer;
            padding-top: 18px;
            text-align: center;
            margin-left: 5px;
            display: inline-block;
            transition: all 2s;
            color: rgba(255,255,255,0.8);
            background: rgba(218,84,46,0.7);
        }

            #Btn_End:hover {
                color: white;
                transition: all 2s;
                background: rgba(218,84,46,0.95);
            }
    </style>
</head>
<body>
    <div id="nav">
        <link rel="stylesheet" href="../Shared/StyleSheet/Nav.css" type="text/css" />
        <div id="menu">
            <div id="logo">
                <a href="Home.aspx">
                    <img src="../Shared/Images/logo.png" height="30" width="30" />
                    <font>基于ASP.NET的人事考勤管理系统</font>
                </a>
            </div>
            <ul id="Item">
                <li>
                    <a href="Home.aspx">
                        <asp:Image ID="ImgIcon1" runat="server" ImageAlign="AbsMiddle" Height="16px" Width="16px" ImageUrl="~/Shared/Images/icon/home_A.png" CssClass="icon" />
                        <font>首页</font>
                    </a>
                </li>
                <li class="opt">
                    <asp:Image ID="ImgIcon2" runat="server" ImageAlign="AbsMiddle" Height="16px" Width="16px" ImageUrl="~/Shared/Images/icon/exam_B.png" CssClass="icon" />
                    <font>员工考勤</font>
                </li>
                <li>
                    <a href="Apply.aspx">
                        <asp:Image ID="ImgIcon3" runat="server" ImageAlign="AbsMiddle" Height="16px" Width="16px" ImageUrl="~/Shared/Images/icon/me_B.png" CssClass="icon" />
                        <font>人事申请</font>
                    </a>
                </li>
                <li id="confIn" runat="server">
                    <a href="Configuration.aspx">
                        <asp:Image ID="ImgIcon4" runat="server" ImageAlign="AbsMiddle" Height="16px" Width="16px" ImageUrl="~/Shared/Images/icon/configure_B.png" CssClass="icon" />
                        <font>管理设置</font>
                    </a>
                </li>
            </ul>
            <div id="User" class="father">
                <asp:Image ID="ImgPortrait" runat="server" ImageAlign="AbsMiddle" Height="36px" Width="36px" ImageUrl="~/Shared/Images/portrait/头像 (1).gif" CssClass="portrait" />
                <font>
                    <asp:Label ID="StaffName" runat="server" Text="管理员" ForeColor="#ADADAD"></asp:Label></font>
                <ul class="son">
                    <li><a href="Information.aspx">个人信息</a></li>
                    <li><a href="ChangePwd.aspx">修改密码</a></li>
                    <li><a href="Login.aspx">退出登录</a></li>
                </ul>
            </div>
        </div>
    </div>
    <div id="content">
        <div id="title">
            <p>基于ASP.NET的人事考勤管理系统&nbsp;>&nbsp;员工考勤</p>
        </div>
        <br />

        <form id="form1" runat="server">
            <div style="width: 70%; padding: 2.5%; height: auto; margin: 0 auto; background: #fff; border: 1px solid #ddd; border-radius: 5px; box-shadow: 2px 0 3px rgba(0,21,41,.35);">
                <div id="time">
                    <p>上班时间:</p>
                    <p>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="StartingWorkTime" runat="server" Text="StartingWorkTime "></asp:Label>
                    </p>
                    <p>下班时间:</p>
                    <p>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="EndingWorkTime" runat="server" Text="EndingWorkTime"></asp:Label>
                    </p>
                    <p>加班时间(非正常上班不计加班时间):</p>
                    <p>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;<asp:Label ID="StartOverTime" runat="server" Text="StartOverTime"></asp:Label>
                    </p>
                </div>
                <br />
                <div id="record">
                    <table style="background: #ecf4f6; text-align: center; width: 100%;" border="0">
                        <tr style="background: #e0f9f9; height: 48px;">
                            <td style="width: 36%;">
                                <asp:Label ID="LabelDate" runat="server" Text="XX月XX日"></asp:Label>
                                打卡情况
                            </td>
                            <td style="width: 32%;">打卡时间</td>
                            <td style="width: 32%;">考勤状态</td>
                        </tr>
                        <tr style="height: 32px;">
                            <td>签到:</td>
                            <td>
                                <asp:Label ID="LabelStartTime" runat="server" Text=""></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="LabelStartStatus" runat="server" Text=""></asp:Label>
                            </td>
                        </tr>
                        <tr style="height: 32px;">
                            <td>签退:</td>
                            <td>
                                <asp:Label ID="LabelEndTime" runat="server" Text=""></asp:Label>
                            </td>
                            <td>
                                <asp:Label ID="LabelEndStatus" runat="server" Text=""></asp:Label>
                            </td>
                        </tr>
                    </table>
                </div>
                <br />
                <div id="attendance">
                    <a id="Btn_Start" runat="server" onserverclick="AttendanceStart" causesvalidation="False">
                        <asp:Image ID="ImageStart" runat="server" ImageAlign="AbsMiddle" Height="64px" Width="64px" ImageUrl="~/Shared/Images/SvgIcon/上班打卡.png" />
                        <br />
                        <font>打卡上班</font>
                    </a>
                    <a id="Btn_End" runat="server" onserverclick="AttendanceEnd" causesvalidation="False">
                        <asp:Image ID="ImageEnd" runat="server" ImageAlign="AbsMiddle" Height="64px" Width="64px" ImageUrl="~/Shared/Images/SvgIcon/下班签退.png" />
                        <br />
                        <font>打卡下班</font>
                    </a>
                </div>
            </div>
            <div style="width: 70%; padding: 2.5%; height: auto; margin: 20px auto; background: #fff; border: 1px solid #ddd; border-radius: 5px; box-shadow: 2px 0 3px rgba(0,21,41,.35);">
                <h3 style="font-size: 18px; margin-bottom: 10px;">个人考勤信息</h3>
                <style>
                    .appinput {
                        border-width: 1px;
                        border-style: solid;
                        background-color: #fff;
                        border-radius: 2px;
                        width: 64px;
                        padding-left: 10px;
                        height: 38px;
                    }

                    .mulapp {
                        width: 100%;
                        min-height: 150px;
                        max-height: 150px;
                        line-height: 20px;
                        resize: vertical;
                        font-size: 18px;
                    }
                </style>
                <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
                <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                    <ContentTemplate>
                        <div style="float: left; margin-right: 30px;">
                            <asp:DropDownList ID="DropDownListYear" runat="server" OnInit="DropDownListYear_Init" CssClass="appinput"></asp:DropDownList>&nbsp;年&nbsp;
                            <asp:DropDownList ID="DropDownListMonth" runat="server" AutoPostBack="True" OnInit="DropDownListMonth_Init" OnSelectedIndexChanged="DropDownListMonth_SelectedIndexChanged" CssClass="appinput"></asp:DropDownList>&nbsp;月&nbsp;
                            <asp:DropDownList ID="DropDownListDay" runat="server" OnInit="DropDownListDay_Init" CssClass="appinput"></asp:DropDownList>&nbsp;日
                        </div>
                        <div style="height: 38px; line-height: 36px; float: left; margin-right: 30px;">
                            <asp:CheckBox ID="CheckBox_MonthResearch" runat="server" Text="按月查询" Checked="true" />&nbsp;&nbsp;&nbsp;&nbsp;
                            <asp:CheckBox ID="CheckBox_YearResearch" runat="server" Text="按年查询" />
                        </div>
                        <button id="Btn_AttendanceResearch" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_AttendanceResearch_ServerClick"><i class="layui-icon">&#xe615;</i>查询</button>
                        <br />
                        <br />
                        <asp:TextBox ID="AttendanceResearchView" runat="server" CssClass="mulapp" TextMode="MultiLine" Enabled="false"></asp:TextBox>
                    </ContentTemplate>
                    <Triggers>
                        <asp:PostBackTrigger ControlID="Btn_AttendanceResearch" />
                    </Triggers>
                </asp:UpdatePanel>
            </div>
        </form>
    </div>
    <footer>
        <link rel="stylesheet" href="../Shared/StyleSheet/Footer.css" type="text/css" />
        <div id="frame_footer">
            <div class="frame_footer_content">
                <div class="text">
                    基于ASP.NET的人事考勤管理系统
                </div>
                <div class="list">
                    <table>
                        <tr class="th">
                            <td>关于企业</td>
                            <td>备案信息</td>
                            <td>支持我们</td>
                        </tr>
                        <tr>
                            <td>
                                <ul>
                                    <li><a href="#">通讯地址</a></li>
                                    <li><a href="#">邮箱地址</a></li>
                                    <li><a href="#">联系电话</a></li>
                                    <li></li>
                                </ul>
                            </td>
                            <td>
                                <ul>
                                    <li><a href="#">闽ICP备号</a></li>
                                    <li><a href="#">闽卫网审字号</a></li>
                                    <li><a href="#">闽公网安备号</a></li>
                                    <li><a href="#">工信部链接</a></li>
                                </ul>
                            </td>
                            <td>
                                <ul>
                                    <li><a href="#">官方微信</a></li>
                                    <li><a href="#">官方微博</a></li>
                                    <li></li>
                                    <li></li>
                                </ul>
                            </td>
                        </tr>
                    </table>
                </div>
            </div>
            <div class="copyright">
                <div style="float: left;">
                    <p>Copyright &copy; 2019 - 2023 IHAN Networks</p>
                </div>
                <div style="float: right;">
                    <a href="#">隐私策略</a>
                    &nbsp;&nbsp;&nbsp;
                    <a href="#">服务条款</a>
                </div>
            </div>
        </div>
    </footer>
</body>
</html>