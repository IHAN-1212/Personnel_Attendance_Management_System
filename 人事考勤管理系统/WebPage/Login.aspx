<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Login.aspx.cs" Inherits="WebPage_Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
    <link rel="shortcut icon" href="../Shared/Images/logo.png" type="image/x-icon" />
    <link rel="stylesheet" href="../Shared/StyleSheet/Login.css" type="text/css" />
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
        <div style="width: 340px; height: 330px; margin: 0 auto; background: #FFF; text-align: left; border-left: 20px solid #FFF; position: relative;">
            <form id="form1" runat="server">
                <font id="til">登录</font>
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
                    <asp:TextBox ID="TextBox_UserName" Style="padding: 0px 10px;" runat="server" Width="260"
                        Height="36" placeholder="员工号/手机号" Font-Size="16px" ForeColor="#666666" BorderStyle="Solid"
                        EnableTheming="False" BorderColor="#DDDDDD" BorderWidth="1px" MaxLength="11" autocomplete="off"></asp:TextBox>
                    <%--autocomplete="off"--%>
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
                    <asp:TextBox ID="TextBox_PassWord" Style="padding: 0px 10px;" runat="server" Width="260"
                        Height="36" placeholder="密码" Font-Size="16px" ForeColor="#666666" BorderStyle="Solid"
                        EnableTheming="False" BorderColor="#DDDDDD" BorderWidth="1px" TextMode="Password">
                    </asp:TextBox>
                </div>
                <div style="margin: 20px 0px;">
                    <asp:LinkButton ID="Forgot" runat="server" CssClass="Link" OnClick="Forgot_Click">忘记密码?</asp:LinkButton>
                    <asp:Label ID="LoginState" runat="server" Text="" CssClass="Link" ForeColor="#ff0000" Style="float: right; margin-right: 25px;"></asp:Label>
                </div>
                <div style="width: 320px; text-align: center;">
                    <a id="Btn_Login" runat="server" onserverclick="Btn_Login_ServerClick">登录</a>
                </div>
                <div style="position: absolute; bottom: 10px; left: 0px;">
                    <font style="font-size: 12px; line-height: 24px;">使用其他方式登录:</font>
                    <asp:ImageButton ID="ImageButton1" runat="server" ImageUrl="~/Shared/Images/微信.png" Width="24px"
                        Height="24px" Style="display: inline-block; vertical-align: middle;" />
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