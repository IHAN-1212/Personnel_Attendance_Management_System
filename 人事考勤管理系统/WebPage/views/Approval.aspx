<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Approval.aspx.cs" Inherits="WebPage_views_Approval" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <link rel="stylesheet" href="../assets/css/layui.css" />
    <link rel="stylesheet" href="../assets/css/view.css" />
    <title></title>
    <style>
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
    <form id="form1" runat="server">
        <div class="layui-content">
            <div class="layui-page-header">
                <div class="pagewrap">
                    <h2 class="title">事务审批</h2>
                </div>
            </div>
            <div class="layui-row">
                <div class="layui-card">
                    <div class="layui-card-body">
                        <style>
                            .gridtextbox {
                                width: 90%;
                                height: 80%;
                                padding-left: 5px;
                            }
                        </style>
                        <asp:GridView ID="GridView1" runat="server" Style="width: 100%; border: 1px solid #E3EAEB;" AutoGenerateColumns="False" DataKeyNames="ApplyID" DataSourceID="SqlDataSource1" CellPadding="4" ForeColor="#333333" GridLines="None" AllowPaging="True" PageSize="12" OnRowCommand="GridView1_RowCommand">
                            <AlternatingRowStyle BackColor="#E3EAEB" />
                            <Columns>
                                <asp:TemplateField HeaderText="申请人" SortExpression="ApplyPerson">
                                    <EditItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Eval("ApplyPerson") %>'></asp:Label>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label1" runat="server" Text='<%# Bind("ApplyPerson") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                    <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="申请项目" SortExpression="ApplyType">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="TextBox1" runat="server" Text='<%# Bind("ApplyType") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="LableApplyType" runat="server" Text='<%# Bind("ApplyType") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                    <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="原因" SortExpression="ApplyReason">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("ApplyReason") %>' TextMode="MultiLine" Style="min-height: 48px; max-height: 64px; max-width: 320px; min-width: 295px; padding-left: 5px;" Enabled="true"></asp:TextBox>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:TextBox ID="TextBox2" runat="server" Text='<%# Bind("ApplyReason") %>' TextMode="MultiLine" Style="min-height: 48px; max-height: 64px; max-width: 320px; min-width: 295px; padding-left: 5px;" Enabled="false"></asp:TextBox>
                                    </ItemTemplate>
                                    <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                    <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="300px" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="开始时间" SortExpression="ApplyStart">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="TextBox3" runat="server" Text='<%# Bind("ApplyStart") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label4" runat="server" Text='<%# Bind("ApplyStart") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                    <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="结束时间" SortExpression="ApplyOff">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="TextBox4" runat="server" Text='<%# Bind("ApplyOff") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label5" runat="server" Text='<%# Bind("ApplyOff") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                    <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="100px" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="天数" SortExpression="ApplyAllDay">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="TextBox5" runat="server" Text='<%# Bind("ApplyAllDay") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label6" runat="server" Text='<%# Bind("ApplyAllDay") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                    <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="50px" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="申请时间" SortExpression="ApplyTime">
                                    <EditItemTemplate>
                                        <asp:TextBox ID="TextBox6" runat="server" Text='<%# Bind("ApplyTime") %>'></asp:TextBox>
                                    </EditItemTemplate>
                                    <ItemTemplate>
                                        <asp:Label ID="Label7" runat="server" Text='<%# Bind("ApplyTime") %>'></asp:Label>
                                    </ItemTemplate>
                                    <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                    <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="200px" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="同意申请" ShowHeader="False">
                                    <ItemTemplate>
                                        <asp:Button ID="Button1" runat="server" CausesValidation="false" CommandName="agree" Text="同意申请" CommandArgument='<%# Bind("ApplyID") %>' class="layui-btn layui-btn-blue " Style="height: 28px; line-height: 28px; padding: 0 12px;" />
                                    </ItemTemplate>
                                    <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                    <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                </asp:TemplateField>
                                <asp:TemplateField HeaderText="拒绝申请" ShowHeader="False">
                                    <ItemTemplate>
                                        <asp:Button ID="Button2" runat="server" CausesValidation="false" CommandName="refuse" Text="拒绝申请" CommandArgument='<%# Bind("ApplyID") %>' class="layui-btn layui-btn-blue " Style="height: 28px; line-height: 28px; padding: 0 12px;" />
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
                        <asp:SqlDataSource ID="SqlDataSource1" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT ApplyID,(select StaffName from Staff where StaffID=ApplyStaffID) as 'ApplyPerson',ApplyType,ApplyReason,convert(char(10), ApplyStart, 126) as ApplyStart, convert(char(10), ApplyOff, 126) as ApplyOff,ApplyAllDay,ApplyTime,ApplyState FROM Apply WHERE ApplyState='待审批'"></asp:SqlDataSource>
                    </div>
                </div>
            </div>
        </div>
        <script src="../assets/layui.all.js"></script>
    </form>
</body>
</html>