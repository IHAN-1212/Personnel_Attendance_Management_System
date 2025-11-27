<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Department.aspx.cs" Inherits="WebPage_views_Department" %>

<%@ Register TagPrefix="ajaxToolkit" Namespace="AjaxControlToolkit" Assembly="AjaxControlToolkit" %>
<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1, maximum-scale=1" />
    <link rel="stylesheet" href="../assets/css/layui.css" />
    <link rel="stylesheet" href="../assets/css/view.css" />
    <title></title>
</head>
<body class="layui-view-body">
    <form id="form1" runat="server">
        <div class="layui-content">
            <div class="layui-page-header">
                <div class="pagewrap">
                    <span class="layui-breadcrumb">
                        <a>基于ASP.NET的人事考勤管理系统</a>
                        <a><cite>部门管理</cite></a>
                    </span>
                    <h2 class="title">部门管理</h2>
                </div>
            </div>
            <div class="layui-row">
                <div id="AddDeptDiv" runat="server" visible="false" class="layui-card">
                    <div class="layui-card-body">
                        <h3 style="font-size: 18px;">添加部门</h3>
                        <asp:TextBox ID="AddDeptName" runat="server" Style="width: 100%; height: 48px; padding-left: 5px; display: block; margin-top: 10px; margin-bottom: 20px;" placeholder="输入部门名" AutoCompleteType="None"></asp:TextBox>
                        <button id="Btn_Submit" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_Submit_ServerClick"><i class="layui-icon">&#xe605;</i>确定</button>
                        <button id="Btn_Cencle" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_Cencle_ServerClick"><i class="layui-icon">&#x1006;</i>取消</button>
                    </div>
                </div>
                <br />
                <div class="layui-card">
                    <div class="layui-card-body">
                        <button id="Btn_AddDept" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_AddDept_ServerClick"><i class="layui-icon">&#xe654;</i>新增</button>
                        <button id="Btn_renovate" runat="server" class="layui-btn layui-btn-blue" onserverclick="Btn_renovate_ServerClick"><i class="layui-icon">&#xe9aa;</i>刷新</button>
                        <div style="width: 100%; margin-top: 10px;">
                            <style>
                                .gridtextbox {
                                    width: 90%;
                                    height: 80%;
                                    padding-left: 5px;
                                }
                            </style>
                            <asp:GridView ID="GridView1" runat="server" Style="width: 100%; border: 1px solid #E3EAEB;" AutoGenerateColumns="False" DataKeyNames="DeptID" DataSourceID="SqlDataSource1" CellPadding="4" ForeColor="#333333" GridLines="None" OnRowCommand="GridView1_RowCommand" AllowPaging="True" PageSize="12" OnRowUpdating="GridView1_RowUpdating">
                                <AlternatingRowStyle BackColor="#E3EAEB" />
                                <Columns>
                                    <asp:TemplateField HeaderText="部门编号" InsertVisible="False" SortExpression="DeptID">
                                        <EditItemTemplate>
                                            <asp:Label ID="LabelDeptID" runat="server" Text='<%# Eval("DeptID") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelDeptID" runat="server" Text='<%# Bind("DeptID") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="部门名称" SortExpression="DeptName">
                                        <EditItemTemplate>
                                            <asp:TextBox ID="TextBoxDeptName" runat="server" Text='<%# Bind("DeptName") %>' CssClass="gridtextbox" autocomplete="off"></asp:TextBox>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelDeptName" runat="server" Text='<%# Bind("DeptName") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="300px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="部门人数" SortExpression="DeptCount">
                                        <EditItemTemplate>
                                            <asp:Label ID="LabelDeptCount" runat="server" Text='<%# Bind("DeptCount") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelDeptCount" runat="server" Text='<%# Bind("DeptCount") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="部门状态" SortExpression="DeptState">
                                        <EditItemTemplate>
                                            <asp:Label ID="LabelDeptState" runat="server" Text='<%# Bind("DeptState") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelDeptState" runat="server" Text='<%# Bind("DeptState") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField ShowHeader="False" HeaderText="修改部门名称">
                                        <EditItemTemplate>
                                            <asp:Button ID="ButtonUpdate" runat="server" CausesValidation="True" CommandName="Update" Text="更新" class="layui-btn layui-btn-blue " Style="height: 28px; line-height: 28px; padding: 0 12px;" />
                                            &nbsp;&nbsp;&nbsp;&nbsp;<asp:Button ID="ButtonCancel" runat="server" CausesValidation="False" CommandName="Cancel" Text="取消" class="layui-btn layui-btn-blue " Style="height: 28px; line-height: 28px; padding: 0 12px;" />
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Button ID="ButtonEdit" runat="server" CausesValidation="False" CommandName="Edit" Text="编辑" class="layui-btn layui-btn-blue" Style="height: 28px; line-height: 28px; padding: 0 12px;" />
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField ShowHeader="False" HeaderText="关闭/重启部门">
                                        <ItemTemplate>
                                            <asp:Button ID="ButtonCloseOrOpen" runat="server" CausesValidation="false" CommandArgument='<%# Bind("DeptID") %>' CommandName="CloseOrOpen" Text="ON/OFF" class="layui-btn layui-btn-blue " Style="height: 28px; line-height: 28px; padding: 0 12px;" />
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
                            <asp:SqlDataSource ID="SqlDataSource1" runat="server"
                                ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True"
                                DeleteCommand="DELETE FROM [Department] WHERE [DeptID] = @DeptID"
                                InsertCommand="INSERT INTO [Department] ([DeptName], [DeptCount], [DeptState]) VALUES (@DeptName, @DeptCount, @DeptState)"
                                ProviderName="System.Data.SqlClient" SelectCommand="SELECT [DeptID], [DeptName], [DeptCount], [DeptState] FROM [Department]"
                                UpdateCommand="UPDATE [Department] SET [DeptName] = @DeptName, [DeptCount] = @DeptCount, [DeptState] = @DeptState WHERE [DeptID] = @DeptID">
                                <DeleteParameters>
                                    <asp:Parameter Name="DeptID" Type="Int32" />
                                </DeleteParameters>
                                <InsertParameters>
                                    <asp:Parameter Name="DeptName" Type="String" />
                                    <asp:Parameter Name="DeptCount" Type="Int32" />
                                    <asp:Parameter Name="DeptState" Type="String" />
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="DeptName" Type="String" />
                                    <asp:Parameter Name="DeptCount" Type="Int32" />
                                    <asp:Parameter Name="DeptState" Type="String" />
                                    <asp:Parameter Name="DeptID" Type="Int32" />
                                </UpdateParameters>
                            </asp:SqlDataSource>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <script src="../assets/layui.all.js"></script>
    </form>
</body>
</html>