<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Post.aspx.cs" Inherits="WebPage_views_Post" %>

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
            <div class="layui-page-header">
                <div class="pagewrap">
                    <span class="layui-breadcrumb">
                        <a>基于ASP.NET的人事考勤管理系统</a>
                        <a><cite>岗位管理</cite></a>
                    </span>
                    <h2 class="title">岗位管理</h2>
                </div>
            </div>
            <style>
                .appinput {
                    border-width: 1px;
                    border-style: solid;
                    background-color: #fff;
                    border-radius: 2px;
                    width: 300px;
                    padding-left: 10px;
                    height: 38px;
                }
            </style>
            <div class="layui-row">
                <div id="AddPostDiv" runat="server" visible="false" class="layui-card">
                    <div class="layui-card-body">
                        <h3 style="font-size: 18px;">添加岗位</h3>
                        <p style="margin-bottom: 10px; margin-top: 10px;">
                            所属部门:
                            <asp:DropDownList ID="DropDownList1" runat="server" CssClass="appinput" DataSourceID="SqlDataSource2" DataTextField="DeptName" DataValueField="DeptID"></asp:DropDownList>
                            <asp:SqlDataSource ID="SqlDataSource2" runat="server" ConnectionString="Data Source=(local);Initial Catalog=毕业设计_人事考勤管理系统;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [DeptID], [DeptName], [DeptState] FROM [Department] WHERE ([DeptState] = @DeptState)">
                                <SelectParameters>
                                    <asp:Parameter DefaultValue="on" Name="DeptState" Type="String" />
                                </SelectParameters>
                            </asp:SqlDataSource>
                        </p>
                        <asp:TextBox ID="AddPostName" runat="server" Style="width: 100%; height: 48px; padding-left: 5px; display: block; margin-bottom: 20px;" placeholder="输入岗位名" AutoCompleteType="None"></asp:TextBox>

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
                            <asp:GridView ID="GridView1" runat="server" Style="width: 100%; border: 1px solid #E3EAEB;" AutoGenerateColumns="False" DataSourceID="SqlDataSource1" CellPadding="4" ForeColor="#333333" GridLines="None" OnRowCommand="GridView1_RowCommand" DataKeyNames="PostID" AllowPaging="True" PageSize="12" OnRowUpdating="GridView1_RowUpdating">
                                <AlternatingRowStyle BackColor="#E3EAEB" />
                                <Columns>
                                    <asp:TemplateField HeaderText="岗位编号" SortExpression="PostID">
                                        <EditItemTemplate>
                                            <asp:Label ID="LabelPostID" runat="server" Text='<%# Eval("PostID") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelPostID" runat="server" Text='<%# Bind("PostID") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="岗位名" SortExpression="PostName">
                                        <EditItemTemplate>
                                            <asp:TextBox ID="TextBoxPostName" runat="server" Text='<%# Bind("PostName") %>' CssClass="gridtextbox" autocomplete="off"></asp:TextBox>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelPostName" runat="server" Text='<%# Bind("PostName") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="300px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="所属部门" SortExpression="DeptName">
                                        <EditItemTemplate>
                                            <asp:Label ID="LabelDeptName" runat="server" Text='<%# Bind("DeptName") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelDeptName" runat="server" Text='<%# Bind("DeptName") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="300px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="岗位人数" SortExpression="PostCount">
                                        <EditItemTemplate>
                                            <asp:Label ID="LabelPostCount" runat="server" Text='<%# Bind("PostCount") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelPostCount" runat="server" Text='<%# Bind("PostCount") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField HeaderText="岗位状态" SortExpression="PostState">
                                        <EditItemTemplate>
                                            <asp:Label ID="LabelPostState" runat="server" Text='<%# Bind("PostState") %>'></asp:Label>
                                        </EditItemTemplate>
                                        <ItemTemplate>
                                            <asp:Label ID="LabelPostState" runat="server" Text='<%# Bind("PostState") %>'></asp:Label>
                                        </ItemTemplate>
                                        <HeaderStyle ForeColor="#555555" Height="48px" HorizontalAlign="Center" VerticalAlign="Middle" BackColor="#E3EAEB" />
                                        <ItemStyle Height="42px" HorizontalAlign="Center" VerticalAlign="Middle" Width="150px" />
                                    </asp:TemplateField>
                                    <asp:TemplateField ShowHeader="False" HeaderText="修改岗位名称">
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
                                    <asp:TemplateField ShowHeader="False" HeaderText="关闭/重启岗位">
                                        <ItemTemplate>
                                            <asp:Button ID="ButtonCloseOrOpen" runat="server" CausesValidation="false" CommandArgument='<%# Bind("PostID") %>' CommandName="CloseOrOpen" Text="ON/OFF" class="layui-btn layui-btn-blue " Style="height: 28px; line-height: 28px; padding: 0 12px;" />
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
                                DeleteCommand="DELETE FROM [Post] WHERE [PostID] = @PostID"
                                InsertCommand="INSERT INTO [Post] ([PostID], [PostName], [DeptID], [PostCount], [PostState]) VALUES (@PostID, @PostName, @DeptID, @PostCount, @PostState)"
                                ProviderName="System.Data.SqlClient"
                                SelectCommand="SELECT [PostID], [PostName], [Department].[DeptName], [PostCount], [PostState] FROM [Department],[Post] WHERE [Post].[DeptID]=[Department].[DeptID]"
                                UpdateCommand="UPDATE [Post] SET [PostName] = @PostName WHERE [PostID] = @PostID">
                                <DeleteParameters>
                                    <asp:Parameter Name="PostID" Type="String" />
                                </DeleteParameters>
                                <InsertParameters>
                                    <asp:Parameter Name="PostID" Type="String" />
                                    <asp:Parameter Name="PostName" Type="String" />
                                    <asp:Parameter Name="DeptID" Type="Int32" />
                                    <asp:Parameter Name="PostCount" Type="Int32" />
                                    <asp:Parameter Name="PostState" Type="String" />
                                </InsertParameters>
                                <UpdateParameters>
                                    <asp:Parameter Name="PostName" Type="String" />
                                    <asp:Parameter Name="DeptID" Type="Int32" />
                                    <asp:Parameter Name="PostCount" Type="Int32" />
                                    <asp:Parameter Name="PostState" Type="String" />
                                    <asp:Parameter Name="PostID" Type="String" />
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