<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Console.aspx.cs" Inherits="WebPage_views_Console" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link rel="stylesheet" href="../assets/css/layui.css" />
    <link rel="stylesheet" href="../assets/css/view.css" />
    <title></title>
</head>
<body class="layui-view-body">
    <form id="form1" runat="server">
        <div class="layui-content">
            <div class="layui-row layui-col-space20">
                <div class="layui-col-sm6 layui-col-md3">
                    <div class="layui-card">
                        <div class="layui-card-body chart-card">
                            <div class="chart-header">
                                <div class="metawrap">
                                    <div class="meta">
                                        <span>在职总员工数</span>
                                    </div>
                                    <div class="total">
                                        <asp:Label ID="LabelStaffOn" runat="server" Text="0"></asp:Label>
                                    </div>
                                </div>
                            </div>
                            <div class="chart-footer">
                                <div class="field">
                                    <span>总员工量</span>
                                    <span>
                                        <asp:Label ID="LabelStaffAll" runat="server" Text="0"></asp:Label>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="layui-col-sm6 layui-col-md3">
                    <div class="layui-card">
                        <div class="layui-card-body chart-card">
                            <div class="chart-header">
                                <div class="metawrap">
                                    <div class="meta">
                                        <span>在运营部门数</span>
                                    </div>
                                    <div class="total">
                                        <asp:Label ID="LabelDeptOn" runat="server" Text="0"></asp:Label>
                                    </div>
                                </div>
                            </div>
                            <div class="chart-footer">
                                <div class="field">
                                    <span>总部门量</span>
                                    <span>
                                        <asp:Label ID="LabelDeptAll" runat="server" Text="0"></asp:Label>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="layui-col-sm6 layui-col-md3">
                    <div class="layui-card">
                        <div class="layui-card-body chart-card">
                            <div class="chart-header">
                                <div class="metawrap">
                                    <div class="meta">
                                        <span>在线岗位数</span>
                                    </div>
                                    <div class="total">
                                        <asp:Label ID="LabelPostOn" runat="server" Text="0"></asp:Label>
                                    </div>
                                </div>
                            </div>
                            <div class="chart-footer">
                                <div class="field">
                                    <span>总岗位量</span>
                                    <span>
                                        <asp:Label ID="LabelPostAll" runat="server" Text="0"></asp:Label>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <div class="layui-col-sm6 layui-col-md3">
                    <div class="layui-card">
                        <div class="layui-card-body chart-card">
                            <div class="chart-header">
                                <div class="metawrap">
                                    <div class="meta">
                                        <span>待审批申请数</span>
                                    </div>
                                    <div class="total">
                                        <asp:Label ID="LabelApprove" runat="server" Text="0"></asp:Label>
                                    </div>
                                </div>
                            </div>
                            <div class="chart-footer">
                                <div class="field">
                                    <span>总申请量</span>
                                    <span>
                                        <asp:Label ID="LabelApply" runat="server" Text="0"></asp:Label>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
                <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>

                <div class="layui-col-sm12 layui-col-md12">
                    <div class="layui-card" style="min-height: 420px; height: auto;">
                        <div class="layui-tab layui-tab-brief">
                            <ul class="layui-tab-title">
                                <li class="layui-this">部门统计</li>
                                <li id="conf_CS" runat="server">企业统计</li>
                                <li id="conf_CQ" runat="server">考勤统计报表</li>
                            </ul>
                            <div class="layui-tab-content">
                                <div class="layui-tab-item layui-show">
                                    <div style="height: 480px;">
                                        <div style="width: 23%; float: left; display: block">
                                            <div style="width: 250px;">
                                                <asp:Image ID="Image1" runat="server" ImageAlign="Middle" ImageUrl="~/WebPage/views/Statistics/Statistics_Dept.aspx" />
                                            </div>
                                            <div style="margin-top: 20px">
                                                <div style="width: 20px; height: 20px; background: #9fe080; float: left; margin-right: 10px;"></div>
                                                部门已上班打卡人数——<asp:Label ID="ChartDepted" runat="server" Text="00"></asp:Label>人
                                            </div>
                                            <div style="margin-top: 15px">
                                                <div style="width: 20px; height: 20px; background: #ff7a7a; float: left; margin-right: 10px;"></div>
                                                部门未上班打卡人数——<asp:Label ID="ChartDeptall" runat="server" Text="00"></asp:Label>人
                                            </div>
                                            <div style="margin-top: 15px">
                                                <div style="width: 20px; height: 20px; background: #5c7bd9; float: left; margin-right: 10px;"></div>
                                                部门请假人数——
                                                    <asp:Label ID="ChartDeptend1" runat="server" Text="00"></asp:Label>人
                                            </div>
                                            <div style="margin-top: 15px">
                                                <div style="width: 20px; height: 20px; background: #ffdc60; float: left; margin-right: 10px;"></div>
                                                部门出差人数——
                                                    <asp:Label ID="ChartDeptend2" runat="server" Text="00"></asp:Label>人
                                            </div>
                                        </div>
                                        <div style="width: 76%; float: right;">
                                            <h2>
                                                <asp:Label ID="LabelHYear1" runat="server" Text="2000"></asp:Label>年
                                            <asp:Label ID="LabelHMonth1" runat="server" Text="01"></asp:Label>月
                                            <asp:Label ID="LabelHDay1" runat="server" Text="01"></asp:Label>日
                                            <asp:Label ID="LabelHDept" runat="server" Text="行政部门"></asp:Label>考勤统计
                                            </h2>
                                            <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                                                <ContentTemplate>

                                                    <asp:GridView ID="GridView_Dept_DailyDept" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataSourceID="SqlDataSourceDailyDept" PageSize="8" Style="width: 100%; border: 1px solid #E3EAEB;" CellPadding="4" ForeColor="#333333" GridLines="None">
                                                        <AlternatingRowStyle BackColor="#E3EAEB" />
                                                        <Columns>
                                                            <asp:TemplateField HeaderText="员工编号" SortExpression="StaffID">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("StaffID") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("StaffID") %>'></asp:Label>
                                                                </ItemTemplate>
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="员工姓名" SortExpression="StaffName">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("StaffName") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("StaffName") %>'></asp:Label>
                                                                </ItemTemplate>
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="签到时间" SortExpression="StartTime">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("StartTime") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("StartTime") %>'></asp:Label>
                                                                </ItemTemplate>
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="考勤状况" SortExpression="AttendanceState">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("AttendanceState") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("AttendanceState") %>'></asp:Label>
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
                                                </ContentTemplate>
                                            </asp:UpdatePanel>

                                            <asp:SqlDataSource ID="SqlDataSourceDailyDept" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient"
                                                SelectCommand="  select o.StaffID,s.StaffName,att.* from Office as o,Staff as s left join Attendance as att
                                            on s.StaffID=att.StaffID and att.AttendanceDate=CONVERT(varchar(12) , getdate(), 112 ) where  o.InState='在岗' and ([DeptID] = @DeptID) and o.StaffID=s.StaffID ">
                                                <SelectParameters>
                                                    <asp:CookieParameter CookieName="LoginUserDeptID" DefaultValue="1000" Name="DeptID" Type="Int32" />
                                                </SelectParameters>
                                            </asp:SqlDataSource>
                                        </div>
                                    </div>
                                </div>
                                <div class="layui-tab-item" id="conf_CSV" runat="server">
                                    <div style="height: 480px;">
                                        <div style="width: 23%; float: left; display: block">
                                            <div style="width: 250px;">
                                                <asp:Image ID="Image3" runat="server" ImageAlign="Middle" ImageUrl="~/WebPage/views/Statistics/Statistics_Copy.aspx" />
                                            </div>
                                            <div style="margin-top: 20px">
                                                <div style="width: 20px; height: 20px; background: #9fe080; float: left; margin-right: 10px;"></div>
                                                企业已上班打卡人数——<asp:Label ID="ChartCopyed" runat="server" Text="00"></asp:Label>人
                                            </div>
                                            <div style="margin-top: 15px">
                                                <div style="width: 20px; height: 20px; background: #ff7a7a; float: left; margin-right: 10px;"></div>
                                                企业未上班打卡人数——<asp:Label ID="ChartCopyall" runat="server" Text="00"></asp:Label>人
                                            </div>
                                            <div style="margin-top: 15px">
                                                <div style="width: 20px; height: 20px; background: #5c7bd9; float: left; margin-right: 10px;"></div>
                                                企业请假人数——<asp:Label ID="ChartCopyend1" runat="server" Text="00"></asp:Label>人
                                            </div>
                                            <div style="margin-top: 15px">
                                                <div style="width: 20px; height: 20px; background: #ffdc60; float: left; margin-right: 10px;"></div>
                                                企业出差人数——<asp:Label ID="ChartCopyend2" runat="server" Text="00"></asp:Label>人
                                            </div>
                                        </div>
                                        <div style="width: 76%; float: right;">
                                            <h2>
                                                <asp:Label ID="LabelHYear2" runat="server" Text="2000"></asp:Label>年
                                            <asp:Label ID="LabelHMonth2" runat="server" Text="01"></asp:Label>月
                                            <asp:Label ID="LabelHDay2" runat="server" Text="01"></asp:Label>日
                                            &nbsp;企业考勤统计
                                            </h2>

                                            <asp:UpdatePanel ID="UpdatePanel2" runat="server">
                                                <ContentTemplate>
                                                    <asp:GridView ID="GridView_Copy_DailyCopy" runat="server" AllowPaging="True" AutoGenerateColumns="False" DataSourceID="SqlDataSourceDailyCopy" PageSize="8" Style="width: 100%; border: 1px solid #E3EAEB;" CellPadding="4" ForeColor="#333333" GridLines="None">
                                                        <AlternatingRowStyle BackColor="#E3EAEB" />
                                                        <Columns>
                                                            <asp:TemplateField HeaderText="员工编号" SortExpression="StaffID">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("StaffID") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label4" runat="server" Text='<%# Bind("StaffID") %>'></asp:Label>
                                                                </ItemTemplate>
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="员工姓名" SortExpression="StaffName">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("StaffName") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label3" runat="server" Text='<%# Bind("StaffName") %>'></asp:Label>
                                                                </ItemTemplate>
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="签到时间" SortExpression="StartTime">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("StartTime") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label2" runat="server" Text='<%# Bind("StartTime") %>'></asp:Label>
                                                                </ItemTemplate>
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                                            </asp:TemplateField>
                                                            <asp:TemplateField HeaderText="考勤状况" SortExpression="AttendanceState">
                                                                <EditItemTemplate>
                                                                    <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("AttendanceState") %>'></asp:TextBox>
                                                                </EditItemTemplate>
                                                                <ItemTemplate>
                                                                    <asp:Label ID="Label1" runat="server" Text='<%# Bind("AttendanceState") %>'></asp:Label>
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
                                                </ContentTemplate>
                                            </asp:UpdatePanel>

                                            <asp:SqlDataSource ID="SqlDataSourceDailyCopy" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="  select o.StaffID,s.StaffName,att.* from Office as o,Staff as s left join Attendance as att on s.StaffID=att.StaffID and att.AttendanceDate=CONVERT(varchar(12) , getdate(), 112 ) where  o.InState='在岗' and o.StaffID=s.StaffID "></asp:SqlDataSource>
                                        </div>
                                    </div>
                                </div>
                                <div class="layui-tab-item" id="conf_CQV" runat="server">
                                    <div style="width: 95%; padding-left: 2.5%; padding-right: 2.5%; margin: 0px auto;">
                                        <h3 style="font-size: 18px; margin-bottom: 10px;">部门考勤报表</h3>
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

                                            .hidegtH {
                                                display: none;
                                            }
                                        </style>
                                        <asp:UpdatePanel ID="UpdatePanel3" runat="server">
                                            <ContentTemplate>
                                                <div style="float: left; margin-right: 30px;">
                                                    <asp:DropDownList ID="DropDownListYear" runat="server" OnInit="DropDownListYear_Init" CssClass="appinput"></asp:DropDownList>&nbsp;年&nbsp;
                                                    <asp:DropDownList ID="DropDownListMonth" runat="server" AutoPostBack="True" OnInit="DropDownListMonth_Init" CssClass="appinput"></asp:DropDownList>&nbsp;月
                                                    <asp:DropDownList ID="DropDownListDeptQuery" runat="server" DataSourceID="SqlDataSourceDeptQuery" DataValueField="DeptID" DataTextField="DeptName" CssClass="appinput" Width="100px"></asp:DropDownList>
                                                    <asp:SqlDataSource ID="SqlDataSourceDeptQuery" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [DeptID], [DeptName], [DeptState] FROM [Department] WHERE ([DeptState] = @DeptState)">
                                                        <SelectParameters>
                                                            <asp:Parameter DefaultValue="on" Name="DeptState" Type="String" />
                                                        </SelectParameters>
                                                    </asp:SqlDataSource>
                                                </div>
                                                <div style="height: 38px; line-height: 36px; float: left; margin-right: 30px;">
                                                    <asp:RadioButton GroupName="DeptQuery" ID="CheckBox_MonthResearch" runat="server" Text="按月查询" Checked="true" />&nbsp;&nbsp;&nbsp;&nbsp;
                                                    <asp:RadioButton GroupName="DeptQuery" ID="CheckBox_YearResearch" runat="server" Text="按年查询" /><br />
                                                </div>
                                                <button id="Btn_AttendanceResearch" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_AttendanceResearch_ServerClick"><i class="layui-icon">&#xe615;</i>查询</button>
                                                <br />
                                                <br />
                                                <table style="width: 100%; border: 1px solid #E3EAEB;">
                                                    <tr>
                                                        <td style="height: 48px; width: 120px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">员工编号</td>
                                                        <td style="height: 48px; width: 120px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">员工姓名</td>
                                                        <td style="height: 48px; width: 100px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">考勤天数</td>
                                                        <td style="height: 48px; width: 100px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">无效考勤天数</td>
                                                        <td style="height: 48px; width: 100px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">正常上班天数</td>
                                                        <td style="height: 48px; width: 100px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">旷工天数</td>
                                                        <td style="height: 48px; width: 100px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">迟到次数</td>
                                                        <td style="height: 48px; width: 100px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">早退次数</td>
                                                        <td style="height: 48px; width: 100px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">请假天数</td>
                                                        <td style="height: 48px; width: 100px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">出差天数</td>
                                                        <td style="height: 48px; width: 120px; text-align: center; vertical-align: middle; background: #E3EAEB; color: #555555;">加班总时长</td>
                                                    </tr>
                                                </table>
                                                <div style="height: 380px; overflow-y: scroll;">

                                                    <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" DataKeyNames="员工编号" Style="width: 100%; border: 1px solid #E3EAEB;" CellPadding="4" ForeColor="#333333" GridLines="None">
                                                        <AlternatingRowStyle BackColor="#E3EAEB" />
                                                        <Columns>
                                                            <asp:BoundField DataField="员工编号" HeaderText="员工编号">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="120px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="员工姓名" HeaderText="员工姓名">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="120px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="考勤天数" HeaderText="考勤天数">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="无效考勤天数" HeaderText="无效考勤天数">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="正常上班天数" HeaderText="正常上班天数">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="旷工天数" HeaderText="旷工天数">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="迟到次数" HeaderText="迟到次数">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="早退次数" HeaderText="早退次数">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="请假天数" HeaderText="请假天数">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="出差天数" HeaderText="出差天数">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                                            </asp:BoundField>
                                                            <asp:BoundField DataField="加班总时长" HeaderText="加班总时长">
                                                                <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" CssClass="hidegtH" />
                                                                <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="120px" />
                                                            </asp:BoundField>
                                                        </Columns>
                                                        <FooterStyle BackColor="#E3EAEB" Font-Bold="True" />
                                                        <HeaderStyle BackColor="#E3EAEB" Font-Bold="True" />
                                                        <RowStyle BackColor="#FFFFFF" />
                                                        <SortedAscendingCellStyle BackColor="#F8FAFA" />
                                                        <SortedAscendingHeaderStyle BackColor="#246B61" />
                                                        <SortedDescendingCellStyle BackColor="#D4DFE1" />
                                                        <SortedDescendingHeaderStyle BackColor="#15524A" />
                                                    </asp:GridView>
                                                </div>
                                            </ContentTemplate>
                                        </asp:UpdatePanel>
                                    </div>
                                </div>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </form>
    <script src="../assets/layui.all.js"></script>
    <script>
        var element = layui.element;
    </script>
</body>
</html>