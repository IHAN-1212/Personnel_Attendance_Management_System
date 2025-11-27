<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Users.aspx.cs" Inherits="WebPage_views_Users" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head>
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
    <link rel="stylesheet" href="../assets/css/layui.css" />
    <link rel="stylesheet" href="../assets/css/view.css" />
</head>
<body class="layui-view-body">
    <form id="form1" runat="server">
        <div class="layui-content">
            <div class="layui-page-header">
                <div class="pagewrap">
                    <span class="layui-breadcrumb">
                        <a>基于ASP.NET的人事考勤管理系统</a>
                        <a><cite>员工档案</cite></a>
                    </span>
                    <h2 class="title">员工档案</h2>
                </div>
            </div>
            <div class="layui-row">
                <div class="layui-card">
                    <style>
                        #informationtabview {
                            background: #fff;
                            width: 90%;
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
                    <div id="informationtabview" runat="server" visible="false">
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
                                    <asp:DropDownList ID="DropDownListDept" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" AutoPostBack="True" DataSourceID="SqlDataSourceDept" DataTextField="DeptName" DataValueField="DeptID">
                                    </asp:DropDownList>
                                    <asp:SqlDataSource ID="SqlDataSourceDept" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [DeptID], [DeptName] FROM [Department] WHERE ([DeptState] = @DeptState)">
                                        <SelectParameters>
                                            <asp:Parameter DefaultValue="on" Name="DeptState" Type="String" />
                                        </SelectParameters>
                                    </asp:SqlDataSource>
                                </td>
                                <td class="informationleft">岗&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;位:
                                </td>
                                <td>
                                    <asp:DropDownList ID="DropDownListPost" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" DataSourceID="SqlDataSourcePost" DataTextField="PostName" DataValueField="PostID" Enabled="false">
                                    </asp:DropDownList>
                                    <asp:SqlDataSource ID="SqlDataSourcePost" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT * FROM [Post]"></asp:SqlDataSource>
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
                                <td colspan="3">
                                    <asp:TextBox ID="TextBox_Hiredate" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                                </td>
                            </tr>
                            <tr style="height: 40px;">
                                <td class="informationleft">手机号码:
                                </td>
                                <td colspan="3">
                                    <asp:TextBox ID="TextBox_TEL" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
                                </td>
                            </tr>
                            <tr style="height: 40px;">
                                <td class="informationleft">电子邮箱:
                                </td>
                                <td colspan="3">
                                    <asp:TextBox ID="TextBox_Email" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" Enabled="False" CssClass="appinput"></asp:TextBox>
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
                                    <asp:Button ID="ButtonCancel" runat="server" Text="取消" CssClass="UNinformationbtn" Enabled="false" OnClick="ButtonCancel_Click" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                                    <asp:Button ID="ButtonExit" runat="server" Text="退出" CssClass="informationbtn" OnClick="ButtonExit_Click" />
                                </td>
                            </tr>
                        </table>
                    </div>
                </div>
                <div class="layui-row">
                    <div class="layui-card">
                        <style>
                            #addstafftabview {
                                background: #fff;
                                width: 90%;
                                padding: 2.5%;
                                height: auto;
                                font-size: 14px;
                                margin: 0 auto;
                                margin-bottom: 50px;
                            }

                            #AddStafftab table tr {
                                margin: 2px 0px 2px 0px;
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
                        <div id="addstafftabview" runat="server" visible="false">
                            <h2 style="width: 100%; height: 48px; border-bottom: 2px solid #999; line-height: 48px; margin-bottom: 10px;">添加员工信息</h2>
                            <table id="AddStaffTab" runat="server" style="font-size: 16px; width: 100%;">
                                <tr style="height: 40px;">
                                    <td class="informationleft">姓&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;名:
                                    </td>
                                    <td>
                                        <asp:TextBox ID="TextBox_AddStaffName" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                    <td class="informationleft">性&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;别:
                                    </td>
                                    <td>

                                        <asp:DropDownList ID="DropDownList_AddSex" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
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
                                        <asp:DropDownList ID="DropDownList_AddDept" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" AutoPostBack="True" DataSourceID="SqlDataSourceAddDept" DataTextField="DeptName" DataValueField="DeptID" OnSelectedIndexChanged="DropDownList_AddDept_SelectedIndexChanged">
                                        </asp:DropDownList>
                                        <asp:SqlDataSource ID="SqlDataSourceAddDept" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [DeptID], [DeptName] FROM [Department] WHERE ([DeptState] = @DeptState)">
                                            <SelectParameters>
                                                <asp:Parameter DefaultValue="on" Name="DeptState" Type="String" />
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </td>
                                    <td class="informationleft">岗&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;位:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownList_AddPost" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" OnInit="DropDownList_AddPost_Init">
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">在职状态:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownList_AddInState" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
                                            <asp:ListItem>在岗</asp:ListItem>
                                            <asp:ListItem>离岗</asp:ListItem>
                                            <asp:ListItem>退休</asp:ListItem>
                                            <asp:ListItem>离职</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                    <td class="informationleft">工作类型:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownList_AddEmType" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
                                            <asp:ListItem Value="1">普通班次</asp:ListItem>
                                            <asp:ListItem Value="2">计时班次</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">用户权限:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownList_AddPower" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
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
                                        <asp:TextBox ID="TextBox_AddBasicSalary" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                </tr>

                                <tr style="height: 40px;">
                                    <td class="informationleft">手机号码:
                                    </td>
                                    <td colspan="3">
                                        <asp:TextBox ID="TextBox_AddTEL" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">电子邮箱:
                                    </td>
                                    <td colspan="3">
                                        <asp:TextBox ID="TextBox_AddEmail" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">身份证号:
                                    </td>
                                    <td colspan="3">
                                        <asp:TextBox ID="TextBox_AddIDNumber" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">毕业院校:
                                    </td>
                                    <td>
                                        <asp:TextBox ID="TextBox_AddGraduate" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                    <td class="informationleft">学&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;位:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownList_AddAcademic" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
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
                                        <asp:TextBox ID="TextBox_AddBankCardNumber" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                    <td class="informationleft">开&nbsp;&nbsp;户&nbsp;&nbsp;行:
                                    </td>
                                    <td>
                                        <asp:TextBox ID="TextBox_AddBank" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">资格证书:
                                    </td>
                                    <td colspan="3">
                                        <asp:TextBox ID="TextBox_AddQualification" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appmul" TextMode="MultiLine" placeholder="可为空"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">家庭住址:
                                    </td>
                                    <td colspan="3">
                                        <asp:TextBox ID="TextBox_AddAddr" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appmul" TextMode="MultiLine"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 80px; text-align: center">
                                    <td colspan="4">
                                        <asp:Button ID="ButtonAddStaff" runat="server" Text="提交" CssClass="informationbtn" OnClick="ButtonAddStaff_Click" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					                    <asp:Button ID="ButtonAddStaffUpset" runat="server" Text="重置" CssClass="informationbtn" OnClick="ButtonAddStaffUpset_Click" />&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
					                    <asp:Button ID="ButtonAddStaffExit" runat="server" Text="退出" CssClass="informationbtn" OnClick="ButtonAddStaffExit_Click" />
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                    <div class="layui-card">
                        <div class="layui-card-body">
                            <div class="form-box">
                                <%--<div class="layui-form layui-form-item">
                                <div class="layui-inline">
                                    <div class="layui-form-mid">用户名:</div>
                                    <div class="layui-input-inline" style="width: 100px;">
                                        <input type="text" autocomplete="off" class="layui-input" />
                                    </div>
                                    <div class="layui-form-mid">邮箱:</div>
                                    <div class="layui-input-inline" style="width: 100px;">
                                        <input type="text" autocomplete="off" class="layui-input" />
                                    </div>
                                    <div class="layui-form-mid">性别:</div>
                                    <div class="layui-input-inline" style="width: 100px;">
                                        <select name="sex">
                                            <option value="1">男</option>
                                            <option value="2">女</option>
                                        </select>
                                    </div>
                                    <button class="layui-btn layui-btn-blue">查询</button>
                                    <button class="layui-btn layui-btn-primary">重置</button>
                                </div>
                            </div>--%>
                                <button class="layui-btn layui-btn-blue" id="Btn_add" runat="server" onserverclick="Btn_add_ServerClick"><i class="layui-icon">&#xe654;</i>新增</button>
                                <button id="Btn_renovate" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_renovate_ServerClick"><i class="layui-icon">&#xe9aa;</i>刷新</button>
                                <asp:GridView ID="GridView1" runat="server" Style="width: 100%; border: 1px solid #E3EAEB; margin-top: 10px;" AutoGenerateColumns="False" DataKeyNames="StaffID" DataSourceID="SqlDataSource1" AllowPaging="True" CellPadding="4" ForeColor="#333333" GridLines="None" PageSize="12" OnRowCommand="GridView1_RowCommand">
                                    <AlternatingRowStyle BackColor="#E3EAEB" />
                                    <Columns>
                                        <asp:TemplateField HeaderText="员工编号" SortExpression="StaffID">
                                            <EditItemTemplate>
                                                <asp:Label ID="Label1" runat="server" Text='<%# Eval("StaffID") %>'></asp:Label>
                                            </EditItemTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="Label1" runat="server" Text='<%# Bind("StaffID") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                            <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="员工姓名" SortExpression="StaffName">
                                            <EditItemTemplate>
                                                <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("StaffName") %>'></asp:TextBox>
                                            </EditItemTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="Label2" runat="server" Text='<%# Bind("StaffName") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                            <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="性别" SortExpression="Sex">
                                            <EditItemTemplate>
                                                <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("Sex") %>'></asp:TextBox>
                                            </EditItemTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="Label3" runat="server" Text='<%# Bind("Sex") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                            <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="部门岗位" SortExpression="部门岗位">
                                            <EditItemTemplate>
                                                <asp:Label ID="Label2" runat="server" Text='<%# Eval("部门岗位") %>'></asp:Label>
                                            </EditItemTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="Label4" runat="server" Text='<%# Bind("部门岗位") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                            <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="手机号码" SortExpression="TEL">
                                            <EditItemTemplate>
                                                <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("TEL") %>'></asp:TextBox>
                                            </EditItemTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="Label5" runat="server" Text='<%# Bind("TEL") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                            <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </asp:TemplateField>
                                        <asp:TemplateField HeaderText="邮箱" SortExpression="Email">
                                            <EditItemTemplate>
                                                <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Email") %>'></asp:TextBox>
                                            </EditItemTemplate>
                                            <ItemTemplate>
                                                <asp:Label ID="Label6" runat="server" Text='<%# Bind("Email") %>'></asp:Label>
                                            </ItemTemplate>
                                            <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                            <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" />
                                        </asp:TemplateField>
                                        <asp:TemplateField ShowHeader="False" HeaderText="详细信息">
                                            <ItemTemplate>
                                                <asp:Button ID="ButtonInformation" runat="server" CausesValidation="false" CommandArgument='<%# Bind("StaffID") %>' CommandName="Information" Text="详细信息" class="layui-btn layui-btn-blue " Style="height: 28px; line-height: 28px; padding: 0 12px;" />
                                            </ItemTemplate>
                                            <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                            <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                        </asp:TemplateField>
                                    </Columns>
                                    <EditRowStyle BackColor="#E3EAEB" HorizontalAlign="Center" VerticalAlign="Middle" BorderStyle="Solid" BorderWidth="1px" BorderColor="White" />
                                    <FooterStyle BackColor="#E3EAEB" Font-Bold="True" />
                                    <HeaderStyle BackColor="#E3EAEB" Font-Bold="True" />
                                    <PagerSettings FirstPageImageUrl="~/Shared/Images/page/第一页.png" FirstPageText="" LastPageImageUrl="~/Shared/Images/page/最后一页.png" LastPageText="" Mode="NextPreviousFirstLast" NextPageImageUrl="~/Shared/Images/page/下一页.png" NextPageText="" PreviousPageImageUrl="~/Shared/Images/page/上一页.png" PreviousPageText="" />
                                    <PagerStyle BackColor="#FFFFFF" HorizontalAlign="Center" VerticalAlign="Bottom" BorderStyle="Solid" BorderWidth="1px" BorderColor="#E3EAEB" />
                                    <RowStyle BackColor="#FFFFFF" />
                                    <SortedAscendingCellStyle BackColor="#F8FAFA" />
                                    <SortedAscendingHeaderStyle BackColor="#246B61" />
                                    <SortedDescendingCellStyle BackColor="#D4DFE1" />
                                    <SortedDescendingHeaderStyle BackColor="#15524A" />
                                </asp:GridView>
                                <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="select Users.StaffID, StaffName ,Sex,DeptName+'--'+PostName as '部门岗位' ,TEL ,Email  from Users,Office,Staff ,Post,Department where Users.StaffID=Office.StaffID and Office.StaffID=Staff.StaffID and Office.DeptID=Department.DeptID and Office.PostID = Post.PostID"></asp:SqlDataSource>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
    </form>
    <script src="../assets/layui.all.js"></script>
</body>
</html>