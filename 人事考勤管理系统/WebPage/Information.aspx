<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Information.aspx.cs" Inherits="WebPage_Information" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>基于ASP.NET的人事考勤管理系统</title>
    <link rel="shortcut icon" href="../Shared/Images/logo.png" type="image/x-icon" />
    <style type="text/css">
        * {
            padding: 0px;
            margin: 0px;
        }

        body {
            background: #f0f2f5;
        }

        #content {
            width: 100%;
            height: auto;
            min-height: calc(100vh - 8px - 64px);
        }
    </style>

    <link rel="stylesheet" href="assets/css/layui.css" />
    <link rel="stylesheet" href="assets/css/view.css" />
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
                <li>
                    <a href="Attendance.aspx">
                        <asp:Image ID="ImgIcon2" runat="server" ImageAlign="AbsMiddle" Height="16px" Width="16px" ImageUrl="~/Shared/Images/icon/exam_B.png" CssClass="icon" />
                        <font>员工考勤</font>
                    </a>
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
        <style>
            #title {
                width: 75%;
                height: 36px;
                line-height: 36px;
                font-size: 14px;
                margin: 0 auto;
                border-bottom: 1px solid #cccccc;
            }

            #informationtabview {
                background: #fff;
                border: 1px solid #ddd;
                border-radius: 5px;
                box-shadow: 2px 0 3px rgba(0,21,41,.35);
                width: 70%;
                padding: 2.5%;
                height: auto;
                font-size: 14px;
                margin: 0 auto;
                margin-bottom: 50px;
            }

            #informationtab table tr {
                margin: 2px 0px 2px 0px;
            }

            .UNinformationbtn {
                border: 1px solid #808080;
                border-radius: 5px;
                color: #999;
                transition: all 1s;
                background-color: #808080;
                width: 96px;
                height: 42px;
            }

            .informationbtn {
                border: 1px solid #1890ff;
                border-radius: 5px;
                color: #fff;
                transition: all 1s;
                background-color: #1890ff;
                width: 96px;
                height: 42px;
            }

                .informationbtn:hover {
                    border: 1px solid #18b0ff;
                    border-radius: 5px;
                    color: #fff;
                    transition: all 1s;
                    width: 96px;
                    height: 42px;
                    transition: all 1s;
                    background-color: #18b0ff;
                    cursor: pointer;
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

            .openappinput {
                border-width: 1px;
                border-style: solid;
                border-color: #3a0000;
                background-color: #fbfff6;
                border-radius: 2px;
                width: calc(100% - 12px);
                padding-left: 10px;
                height: 38px;
            }

            .informationleft {
                width: 100px;
                padding-left: 30px;
            }

            .appmul {
                border-width: 1px;
                border-style: solid;
                background-color: #fff;
                border-radius: 2px;
                min-height: 150px;
                max-height: 150px;
                line-height: 20px;
                resize: vertical;
                width: calc(100% - 12px);
                padding-left: 10px;
            }

            .openappmul {
                border-width: 1px;
                border-style: solid;
                border-color: #3a0000;
                background-color: #fbfff6;
                border-radius: 2px;
                min-height: 150px;
                max-height: 150px;
                line-height: 20px;
                resize: vertical;
                width: calc(100% - 12px);
                padding-left: 10px;
            }
        </style>
        <div id="title">
            <p>基于ASP.NET的人事考勤管理系统&nbsp;>&nbsp;个人信息</p>
        </div>
        <br />
        <form id="form1" runat="server">
            <div id="informationtabview">
                <h2 style="width: 100%; height: 48px; border-bottom: 2px solid #999; line-height: 48px; margin-bottom: 10px;">员工个人信息</h2>
                <table id="InformationTab" runat="server" style="font-size: 16px; width: 100%;">
                    <tr style="height: 40px;">
                        <td class="informationleft">员工编号:
                        </td>
                        <td>
                            <asp:TextBox ID="TextBox_StaffID" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                        </td>
                        <td class="informationleft">账户密码:
                        </td>
                        <td>
                            <asp:TextBox ID="TextBox_UserPwd" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">姓&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;名:
                        </td>
                        <td>
                            <asp:TextBox ID="TextBox_StaffName" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                        </td>
                        <td class="informationleft">性&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;别:
                        </td>
                        <td>
                            <asp:DropDownList ID="DropDownListSex" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
                                <asp:ListItem Value="man">男</asp:ListItem>
                                <asp:ListItem Value="woman">女</asp:ListItem>
                                <asp:ListItem Value="other">其他</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">部&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;门:
                        </td>
                        <td>
                            <asp:DropDownList ID="DropDownListDept" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Enabled="False" Style="width: 100%;" DataSourceID="SqlDataSource1" DataTextField="DeptName" DataValueField="DeptID">
                            </asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [DeptID], [DeptName] FROM [Department] WHERE ([DeptState] = @DeptState)">
                                <SelectParameters>
                                    <asp:Parameter DefaultValue="on" Name="DeptState" Type="String" />
                                </SelectParameters>
                            </asp:SqlDataSource>
                        </td>
                        <td class="informationleft">岗&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;位:
                        </td>
                        <td>
                            <asp:DropDownList ID="DropDownListPost" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Enabled="False" Style="width: 100%;" DataSourceID="SqlDataSource2" DataTextField="PostName" DataValueField="PostID">
                            </asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [PostID], [PostName] FROM [Post] WHERE ([PostState] = @PostState)">
                                <SelectParameters>
                                    <asp:Parameter DefaultValue="on" Name="PostState" Type="String" />
                                </SelectParameters>
                            </asp:SqlDataSource>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">在职状态:
                        </td>
                        <td>
                            <asp:DropDownList ID="DropDownList_InState" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput" Style="width: 100%;">
                                <asp:ListItem>在岗</asp:ListItem>
                                <asp:ListItem>离岗</asp:ListItem>
                                <asp:ListItem>退休</asp:ListItem>
                                <asp:ListItem>离职</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td class="informationleft">工作类型:
                        </td>
                        <td>
                            <asp:DropDownList ID="DropDownList_EmType" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput" Style="width: 100%;">
                                <asp:ListItem Value="1">普通班次</asp:ListItem>
                                <asp:ListItem Value="2">计时班次</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">用户权限:
                        </td>
                        <td>
                            <asp:DropDownList ID="DropDownList_Power" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput" Style="width: 100%;">
                                <asp:ListItem Value="o">普通员工</asp:ListItem>
                                <asp:ListItem Value="d">部门管理员</asp:ListItem>
                                <asp:ListItem Value="a">行政部门员工</asp:ListItem>
                                <asp:ListItem Value="p">人事部门员工</asp:ListItem>
                                <asp:ListItem Value="t">系统管理员</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                        <td class="informationleft">底&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;薪:
                        </td>
                        <td>
                            <asp:TextBox ID="TextBox_BasicSalary" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">入职时间:
                        </td>
                        <td coLspan="3">M         $  0�      �       ,asp:UextBOx ID="TextBox_Hiredate" AutoComplateType="None" runat="ser~er" Fonv-Size="�6px" ForeC/hor="#666666" Enabled"Felse" CssClass="app�nput"></asp:TextB�x>
       �         `      </td>
 (       0      `   </tr��                  0 <tr style="height: 40px;">
 �                  (   <td class�"informationleft">手机号砉:
     $!                 </td>
   !             "      <td cndspan="3">
                            <asp:TExtBox ID="Textbox_TEL" AutoCompleteType="None" runa|="server" Font-Size="16px" ForeColor="#666666""Enabled="False" CssClass="appinput"></asp:TexuBoh>
          "             </td>*       �            </tr>
              `     <tr style="height: 40px;">
                        <4d class="informatiknleft">电子�¦箱:	
     0     �            </td>
             $          <td bolspan="3">
�     �                     <asp:TextBox ID="textBox_Email" AutoCompldteType=2NOne2 rwnat="server" Font-Si~E="16px" ForeColor="#666666" Enabled="False" CssClass="appinput" placeholder="企业邮箱公式:姓全拼+名首字母+员工编号后4位 @cwsfly.com"></asp:TextBox>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">身份证号:
                        </td>
                        <td colspan="3">
                            <asp:TextBox ID="TextBox_IDNumber" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">毕业院校:
                        </td>
                        <td>
                            <asp:TextBox ID="TextBox_Graduate" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                        </td>
                        <td class="informationleft">学&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;位:
                        </td>
                        <td>
                            <asp:DropDownList ID="DropDownListAcademic" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput" Style="width: 100%;">
                                <asp:ListItem>大专</asp:ListItem>
                                <asp:ListItem>本科</asp:ListItem>
                                <asp:ListItem>研究生</asp:ListItem>
                                <asp:ListItem>博士</asp:ListItem>
                            </asp:DropDownList>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">银行卡号:
                        </td>
                        <td>
                            <asp:TextBox ID="TextBox_BankCardNumber" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                        </td>
                        <td class="informationleft">开&nbsp;&nbsp;户&nbsp;&nbsp;行:
                        </td>
                        <td>
                            <asp:TextBox ID="TextBox_Bank" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">资格证书:
                        </td>
                        <td colspan="3">
                            <asp:TextBox ID="TextBox_Qualification" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appmul" TextMode="MultiLine"></asp:TextBox>
                        </td>
                    </tr>
                    <tr style="height: 40px;">
                        <td class="informationleft">家庭住址:
                        </td>
                        <td colspan="3">
                            <asp:TextBox ID="TextBox_Addr" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appmul" TextMode="MultiLine"></asp:TextBox>
                        </td>
                    </tr>
                    <tr style="height: 80px; text-align: center">
                        <td colspan="4">
                            <asp:Button ID="ButtonAlert" runat="server" Text="更改信息" CssClass="informationbtn" OnClick="ButtonAlert_Click" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="ButtonUpdate" runat="server" Text="提交更改" CssClass="UNinformationbtn" Enabled="false" OnClick="ButtonUpdate_Click" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="ButtonCancel" runat="server" Text="取消" CssClass="UNinformationbtn" Enabled="false" OnClick="ButtonCancel_Click" />
                        </td>
                    </tr>
                </table>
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