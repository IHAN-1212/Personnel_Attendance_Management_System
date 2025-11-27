<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Transfer.aspx.cs" Inherits="WebPage_views_Transfer" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link rel="stylesheet" href="../assets/css/layui.css" />
    <link rel="stylesheet" href="../assets/css/view.css" />
    <title></title>
    <style>
    </style>
</head>
<body class="layui-view-body">
    <form id="form1" runat="server">
        <div class="layui-content">
            <div class="layui-page-header">
                <div class="pagewrap">
                    <span class="layui-breadcrumb">
                        <a>基于ASP.NET的人事考勤管理系统</a>
                        <a><cite>人事调整</cite></a>
                    </span>
                    <h2 class="title">人事调整</h2>
                </div>
            </div>
            <div class="layui-row">
                <div class="layui-card" id="TransferAddForm" runat="server" visible="false">
                    <div class="layui-card-body">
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
                        <div id="informationtabview">
                            <h2 style="width: 100%; height: 48px; border-bottom: 2px solid #999; line-height: 48px; margin-bottom: 10px;">员工人事调整表单</h2>
                            <div style="line-height: 48px;">
                                <table id="Table1" runat="server" style="font-size: 16px; width: 100%; margin-top: 20px;">
                                    <tr style="height: 40px;">
                                        <td class="informationleft">员工编号:
                                        </td>
                                        <td>
                                            <asp:TextBox ID="TextBox_StaffID" autocomplete="off" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" placeholder="输入要进行人事调整员工的员工编号" MaxLength="10"></asp:TextBox>
                                            <button id="Btn_Search" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_Search_ServerClick"><i class="layui-icon">&#xe615;</i>搜索员工信息</button>
                                            <button id="Btn_Cencle" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_Cencle_ServerClick"><i class="layui-icon">&#x1006;</i>取消</button>
                                        </td>
                                    </tr>
                                </table>
                            </div>
                            <table id="InformationTab" runat="server" style="font-size: 16px; width: 100%; margin-top: 20px;" visible="false">
                                <tr style="height: 40px;">
                                    <td class="informationleft">姓&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;名:
                                    </td>
                                    <td>
                                        <asp:TextBox ID="TextBox_StaffName" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Enabled="False"></asp:TextBox>
                                    </td>
                                    <td class="informationleft">性&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;别:
                                    </td>
                                    <td>
                                        <asp:TextBox ID="TextBox_Sex" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Enabled="False"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">原&nbsp;&nbsp;部&nbsp;&nbsp;门:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListDept" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" AutoPostBack="True" DataSourceID="SqlDataSourceDept" DataTextField="DeptName" DataValueField="DeptID" Enabled="false">
                                        </asp:DropDownList>
                                    </td>
                                    <td class="informationleft">现&nbsp;&nbsp;部&nbsp;&nbsp;门:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListDeptNow" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" AutoPostBack="True" DataSourceID="SqlDataSourceDept" DataTextField="DeptName" DataValueField="DeptID" OnSelectedIndexChanged="DropDownListDeptNow_SelectedIndexChanged">
                                        </asp:DropDownList>
                                        <asp:SqlDataSource ID="SqlDataSourceDept" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [DeptID], [DeptName] FROM [Department] WHERE ([DeptState] = @DeptState)">
                                            <SelectParameters>
                                                <asp:Parameter DefaultValue="on" Name="DeptState" Type="String" />
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">原&nbsp;&nbsp;岗&nbsp;&nbsp;位:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListPost" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" Enabled="False" DataSourceID="SqlDataSourcePost" DataTextField="PostName" DataValueField="PostID">
                                        </asp:DropDownList>
                                        <asp:SqlDataSource ID="SqlDataSourcePost" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [PostID], [PostName] FROM [Post]"></asp:SqlDataSource>
                                    </td>
                                    <td class="informationleft">现&nbsp;&nbsp;岗&nbsp;&nbsp;位:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListPostNow" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" DataSourceID="SqlDataSourceNewPost" DataTextField="PostName" DataValueField="PostID">
                                        </asp:DropDownList>
                                        <asp:SqlDataSource ID="SqlDataSourceNewPost" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [PostID], [PostName] FROM [Post] WHERE (([DeptID] = @DeptID) AND ([PostState] = @PostState))">
                                            <SelectParameters>
                                                <asp:ControlParameter ControlID="DropDownListDeptNow" DefaultValue="1000" Name="DeptID" PropertyName="SelectedValue" Type="Int32" />
                                                <asp:Parameter DefaultValue="on" Name="PostState" Type="String" />
                                            </SelectParameters>
                                        </asp:SqlDataSource>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">原&nbsp;&nbsp;底&nbsp;&nbsp;薪:
                                    </td>
                                    <td>
                                        <asp:TextBox ID="TextBox_BasicSalary" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Enabled="False"></asp:TextBox>
                                    </td>
                                    <td class="informationleft">现&nbsp;&nbsp;底&nbsp;&nbsp;薪:
                                    </td>
                                    <td>
                                        <asp:TextBox ID="TextBox_BasicSalaryNow" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">在职状态:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListInState" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" Enabled="False">
                                            <asp:ListItem>在岗</asp:ListItem>
                                            <asp:ListItem>离岗</asp:ListItem>
                                            <asp:ListItem>退休</asp:ListItem>
                                            <asp:ListItem>离职</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                    <td class="informationleft">在职状态:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListInStateNow" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
                                            <asp:ListItem>在岗</asp:ListItem>
                                            <asp:ListItem>离岗</asp:ListItem>
                                            <asp:ListItem>退休</asp:ListItem>
                                            <asp:ListItem>离职</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">就职类型:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListEmType" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" Enabled="False">
                                            <asp:ListItem Value="1">普通班次</asp:ListItem>
                                            <asp:ListItem Value="2">计时班次</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                    <td class="informationleft">就职类型:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListEmTypeNow" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
                                            <asp:ListItem Value="1">普通班次</asp:ListItem>
                                            <asp:ListItem Value="2">计时班次</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">权限:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListPower" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;" Enabled="False">
                                            <asp:ListItem Value="o">普通员工</asp:ListItem>
                                            <asp:ListItem Value="d">部门管理员</asp:ListItem>
                                            <asp:ListItem Value="a">行政部门员工</asp:ListItem>
                                            <asp:ListItem Value="p">人事部门员工</asp:ListItem>
                                            <asp:ListItem Value="t">系统管理员</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                    <td class="informationleft">权限:
                                    </td>
                                    <td>
                                        <asp:DropDownList ID="DropDownListPowerNow" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appinput" Style="width: 100%;">
                                            <asp:ListItem Value="o">普通员工</asp:ListItem>
                                            <asp:ListItem Value="d">部门管理员</asp:ListItem>
                                            <asp:ListItem Value="a">行政部门员工</asp:ListItem>
                                            <asp:ListItem Value="p">人事部门员工</asp:ListItem>
                                            <asp:ListItem Value="t">系统管理员</asp:ListItem>
                                        </asp:DropDownList>
                                    </td>
                                </tr>
                                <tr style="height: 40px;">
                                    <td class="informationleft">调整说明:
                                    </td>
                                    <td colspan="3">
                                        <asp:TextBox ID="TextBox_Instructions" AutoCompleteType="None" runat="server" Font-Size="16px" ForeColor="#666666" CssClass="appmul" TextMode="MultiLine"></asp:TextBox>
                                    </td>
                                </tr>
                                <tr style="height: 80px; text-align: center">
                                    <td colspan="4">
                                        <button id="Btn_TSubmit" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_TSubmit_ServerClick"><i class="layui-icon">&#xe654;</i>提交</button>
                                        <button id="Btn_TCencle" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_TCencle_ServerClick"><i class="layui-icon">&#x1006;</i>取消</button>
                                    </td>
                                </tr>
                            </table>
                        </div>
                    </div>
                </div>
                <div class="layui-card">
                    <div class="layui-card-body">
                        <button id="Btn_NewTransfer" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_NewTransfer_ServerClick"><i class="layui-icon">&#xe654;</i>新增</button>
                        <div style="width: 100%; margin-top: 10px;">
                            <asp:GridView ID="GridView1" runat="server" Style="width: 100%; border: 1px solid #E3EAEB;" AutoGenerateColumns="False" CellPadding="4" ForeColor="#333333" GridLines="None" AllowSorting="True" DataSourceID="SqlDataSource1">
                                <AlternatingRowStyle BackColor="#E3EAEB" />
                                <Columns>
                                    <%--<asp:TemplateField HeaderText="调整编号" InsertVisible="False" SortExpression="TransferID">
                                        <EditItemTemplate>
                                            <asp:Label ID="Label1" runat="server" Text='<%# Eval("TransferID") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label1" runat="server" Text='<%# Bind("TransferID") %>'></asp:Label>
                                        </ItemTemplate>
                                    </asp:TemplateField>--%>
                                    <asp:TemplateField HeaderText="员工编号" SortExpression="StaffID">
                                        <EditItemTemplate>
                                            <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("StaffID") %>'></asp:TextBox>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label2" runat="server" Text='<%# Bind("StaffID") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="120px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="员工姓名" SortExpression="StaffName">
                                        <EditItemTemplate>
                                            <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("StaffName") %>'></asp:TextBox>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label3" runat="server" Text='<%# Bind("StaffName") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="92px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="调整时间" SortExpression="TransferTime">
                                        <EditItemTemplate>
                                            <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("TransferTime") %>'></asp:TextBox>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label4" runat="server" Text='<%# Bind("TransferTime") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="160px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="调整说明" SortExpression="Instructions">
                                        <EditItemTemplate>
                                            <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("Instructions") %>'></asp:TextBox>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("Instructions") %>' TextMode="MultiLine" Style="min-height: 48px; max-height: 48px; max-width: 230px; min-width: 230px; padding-left: 5px;" Enabled="false"></asp:TextBox>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="230px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="原部门岗位" SortExpression="原部门岗位">
                                        <EditItemTemplate>
                                            <asp:Label ID="Label2" runat="server" Text='<%# Eval("原部门岗位") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label6" runat="server" Text='<%# Bind("原部门岗位") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="现部门岗位" SortExpression="现部门岗位">
                                        <EditItemTemplate>
                                            <asp:Label ID="Label3" runat="server" Text='<%# Eval("现部门岗位") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label7" runat="server" Text='<%# Bind("现部门岗位") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="基本薪酬" SortExpression="基本薪酬">
                                        <EditItemTemplate>
                                            <asp:Label ID="Label4" runat="server" Text='<%# Eval("基本薪酬") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label8" runat="server" Text='<%# Bind("基本薪酬") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="120px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="就职类型" SortExpression="就职类型">
                                        <EditItemTemplate>
                                            <asp:Label ID="Label5" runat="server" Text='<%# Eval("就职类型") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label9" runat="server" Text='<%# Bind("就职类型") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="80px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="在职状态" SortExpression="在职状态">
                                        <EditItemTemplate>
                                            <asp:Label ID="Label6" runat="server" Text='<%# Eval("在职状态") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label10" runat="server" Text='<%# Bind("在职状态") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="96px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="权限" SortExpression="权限">
                                        <EditItemTemplate>
                                            <asp:Label ID="Label7" runat="server" Text='<%# Eval("权限") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="Label11" runat="server" Text='<%# Bind("权限") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="64px" />
                                    </asp:TemplateField>
                                </Columns>
                                <EditRowStyle BackColor="#E3EAEB" HorizontalAlign="Center" VerticalAlign="Middle" BorderStyle="Solid" BorderWidth="1px" BorderColor="White" />
                                <FooterStyle BackColor="#E3EAEB" Font-Bold="True" />
                                <HeaderStyle BackColor="#E3EAEB" Font-Bold="True" />
                                <RowStyle BackColor="#FFFFFF" />
                                <SortedAscendingHeaderStyle Font-Underline="true" />
                                <SortedAscendingCellStyle ForeColor="DarkRed" />
                                <SortedDescendingCellStyle />
                                <SortedDescendingHeaderStyle Font-Underline="false" />
                            </asp:GridView>
                            <p>*就职类型&nbsp;-&nbsp;1:普通班次,&nbsp;2:计时班次;&nbsp;&nbsp;&nbsp;&nbsp;权限&nbsp;-&nbsp;o:普通员工,&nbsp;p:人事部门员工,&nbsp;d:部门管理员,&nbsp;a:行政部门员工,&nbsp;t:系统管理员.</p>
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT TransferID, t.StaffID, s.StaffName, TransferTime, Instructions,od.DeptName+' '+op.PostName as '原部门岗位',  nd.DeptName+' '+np.PostName as '现部门岗位', TRIM(str(OriginalBasicSalary))+'&rarr;'+TRIM(str(NowBasicSalary)) as '基本薪酬',OriginalEmType +'&rarr;'+NewEmType as '就职类型', OriginalInState+'&rarr;'+NewInState as '在职状态', OriginalPower+'&rarr;'+NewPower as '权限'
FROM [Transfer] as t,[Staff] as s,[Department] as od,[Post] as op,[Department] as nd,[Post] as np where t.StaffID=s.StaffID and t.OriginalDeptID =od.DeptID and t.OriginalPostID=op.PostID and t.NowDeptID=nd.DeptID and t.NowPostID=np.PostID"></asp:SqlDataSource>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="../assets/layui.all.js"></script>
</body>
</html>