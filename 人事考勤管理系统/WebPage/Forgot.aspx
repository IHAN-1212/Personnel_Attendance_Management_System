<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Forgot.aspx.cs" Inherits="WebPage_Forgot" %>

<!DOCTYPE html>

<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
    <link rel="shortcut icon" href="../Shared/Images/logo.png" type="image/x-icon" />
    <style>
        * {
            padding: 0px;
            margin: 0px;
        }

        body {
            background: #EEEEEE;
        }

        #frame_nav {
            width: 100%;
            height: 54px;
            background: #001529;
            box-shadow: rgb(4 17 29 / 50%) 0px 0px 4px 0px;
            position: sticky;
            top: 0px;
            z-index: 110;
        }

        .frame_nav_menu {
            width: 80%;
            height: 54px;
            margin: 0 auto;
            color: rgba(255, 255, 255, 0.65);
        }

        .frame_nav_logo {
            width: 300px;
            height: 54px;
            display: inline-block;
            float: left;
        }

            .frame_nav_logo a {
                text-decoration: none;
                display: inline-block;
            }

                .frame_nav_logo a img {
                    display: inline-block;
                    vertical-align: middle;
                }

                .frame_nav_logo a font {
                    padding-left: 5px;
                    line-height: 54px;
                    color: white;
                    font-size: 16px;
                }

        #frame_content {
            width: 100%;
            text-align: center;
            background: url("../Shared/Images/background.jpg") no-repeat;
            height: calc(100vh - 8px - 54px);
            justify-content: center;
            /*子元素水平居中*/
            align-items: center;
            /*子元素垂直居中*/
            display: -webkit-flex;
        }

        #til {
            width: 290px;
            padding: 10px 15px;
            /*上下  左右*/
            display: block;
            font-size: 20px;
            font-weight: 600;
            border-bottom: 3px solid #1890ff;
            color: #000000;
            margin-top: 10px;
        }

        #frame_content .TBox {
            border-radius: 1px;
            margin-top: 8px;
        }

        .ChangeBtn a {
            cursor: pointer;
            background: #1c80f2;
            color: #fff;
            border-radius: 5%;
            width: 54px;
            text-decoration: none;
            display: inline-block;
            height: 32px;
            line-height: 32px;
            font-size: 14px;
            transition: all 2s;
            margin: 0 auto;
        }

            .ChangeBtn a:hover {
                background: #18b0ff;
                transition: all 2s;
            }
    </style>
</head>

<body>
    <div id="frame_nav">
        <div class="frame_nav_menu">
            <div class="frame_nav_logo">
                <a href="#">
                    <img src="../Shared/Images/logo.png" height="30" width="30" />
                    <font>基于ASP.NET的人事考勤管理系统</font>
                </a>
            </div>
        </div>
    </div>
    <div id="frame_content">
        <div style="width: 340px; height: 360px; margin: 0 auto; background: #FFF; text-align: left; border-left: 20px solid #FFF; position: relative;">
            <form id="form1" runat="server">
                <font id="til">忘记密码</font>
                <div style="margin: 20px 0px;">
                    <div style="float: left; width: 36px; height: 36px; line-height: 44px; text-align: center; background: #DDD; border: 1px solid #DDDDDD;">
                        <?xml version="1.0" encoding="UTF-8" ?>
                        <svg width="20" height="20" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect x="4" y="8" width="40" height="32" rx="2" stroke="#888" stroke-width="3" stroke-linejoin="miter" />
                            <path d="M17 25C19.2091 25 21 23.2091 21 21C21 18.7909 19.2091 17 17 17C14.7909 17 13 18.7909 13 21C13 23.2091 14.7909 25 17 25Z" fill="none" stroke="#888" stroke-width="3" stroke-linejoin="miter" />
                            <path d="M23 31C23 27.6863 20.3137 25 17 25C13.6863 25 11 27.6863 11 31" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="miter" />
                            <path d="M28 20H36" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="miter" />
                            <path d="M30 28H36" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="miter" />
                        </svg>
                    </div>
                    <asp:TextBox ID="TextBox_StaffID" Style="padding: 0px 10px;" runat="server" Width="260"
                        Height="36" placeholder="员工号" Font-Size="16px" ForeColor="#666666" BorderStyle="Solid"
                        EnableTheming="False" BorderColor="#DDDDDD" BorderWidth="1px" autocomplete="off" MaxLength="10"></asp:TextBox>
                </div>
                <div style="margin: 20px 0px;">
                    <div style="float: left; width: 36px; height: 36px; line-height: 44px; text-align: center; background: #DDD; border: 1px solid #DDDDDD;">
                        <?xml version="1.0" encoding="UTF-8" ?>
                        <svg width="20" height="20" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect x="4" y="8" width="40" height="32" rx="2" stroke="#888" stroke-width="3" stroke-linejoin="miter" />
                            <path d="M17 25C19.2091 25 21 23.2091 21 21C21 18.7909 19.2091 17 17 17C14.7909 17 13 18.7909 13 21C13 23.2091 14.7909 25 17 25Z" fill="none" stroke="#888" stroke-width="3" stroke-linejoin="miter" />
                            <path d="M23 31C23 27.6863 20.3137 25 17 25C13.6863 25 11 27.6863 11 31" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="miter" />
                            <path d="M28 20H36" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="miter" />
                            <path d="M30 28H36" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="miter" />
                        </svg>
                    </div>
                    <asp:TextBox ID="TextBox_IDNumber" Style="padding: 0px 10px;" runat="server" Width="260"
                        Height="36" placeholder="身份证号码" Font-Size="16px" ForeColor="#666666" BorderStyle="Solid"
                        EnableTheming="False" BorderColor="#DDDDDD" BorderWidth="1px" autocomplete="off" MaxLength="18"></asp:TextBox>
                </div>
                <div style="margin: 20px 0px;">
                    <div style="float: left; width: 36px; height: 36px; line-height: 44px; text-align: center; background: #DDD; border: 1px solid #DDDDDD;">
                        <?xml version="1.0" encoding="UTF-8" ?>
                        <svg width="20" height="20" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect width="48" height="48" fill="white" fill-opacity="0.01" />
                            <rect x="6" y="22" width="36" height="22" rx="2" fill="none" stroke="#888" stroke-width="3" stroke-linejoin="bevel" />
                            <path d="M14 22V14C14 8.47715 18.4772 4 24 4C29.5228 4 34 8.47715 34 14V22" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="bevel" />
                            <path d="M24 30V36" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="bevel" />
                        </svg>
                    </div>
                    <asp:TextBox ID="TextBox_NewPassWord" Style="padding: 0px 10px;" runat="server" Width="260"
                        Height="36" placeholder="新密码" Font-Size="16px" ForeColor="#666666" BorderStyle="Solid"
                        EnableTheming="False" BorderColor="#DDDDDD" BorderWidth="1px" TextMode="Password">
                    </asp:TextBox>
                </div>
                <div style="margin: 20px 0px;">
                    <div style="float: left; width: 36px; height: 36px; line-height: 44px; text-align: center; background: #DDD; border: 1px solid #DDDDDD;">
                        <?xml version="1.0" encoding="UTF-8" ?>
                        <svg width="20" height="20" viewBox="0 0 48 48" fill="none" xmlns="http://www.w3.org/2000/svg">
                            <rect width="48" height="48" fill="white" fill-opacity="0.01" />
                            <rect x="6" y="22" width="36" height="22" rx="2" fill="none" stroke="#888" stroke-width="3" stroke-linejoin="bevel" />
                            <path d="M14 22V14C14 8.47715 18.4772 4 24 4C29.5228 4 34 8.47715 34 14V22" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="bevel" />
                            <path d="M24 30V36" stroke="#888" stroke-width="3" stroke-linecap="round" stroke-linejoin="bevel" />
                        </svg>
                    </div>
                    <asp:TextBox ID="TextBox_AgainPassWord" Style="padding: 0px 10px;" runat="server" Width="260"
                        Height="36" placeholder="确认密码" Font-Size="16px" ForeColor="#666666" BorderStyle="Solid"
                        EnableTheming="False" BorderColor="#DDDDDD" BorderWidth="1px" TextMode="Password">
                    </asp:TextBox>
                </div>
                <div style="width: 320px; text-align: center;" class="ChangeBtn">
                    <a id="Btn_Change" runat="server" onserverclick="Btn_Change_ServerClick">修改</a>
                    &nbsp;&nbsp;
                    <a href="Login.aspx">返回</a>
                </div>
            </form>
        </div>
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