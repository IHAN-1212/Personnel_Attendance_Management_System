<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Configuration.aspx.cs" Inherits="WebPage_Configuration" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title>基于ASP.NET的人事考勤管理系统</title>
    <link rel="shortcut icon" href="../Shared/Images/logo.png" type="image/x-icon" />
    <meta charset="UTF-8" />
    <style>
        * {
            padding: 0px;
            margin: 0px;
        }
    </style>
    <link rel="stylesheet" href="assets/css/layui.css" />
    <link rel="stylesheet" href="assets/css/admin.css" />
    <script src="assets/layui.js"></script>
    <script type="text/javascript">
        layui.define(['element', 'layer'], function (exports) {
            var $ = layui.$, $body = $('body'),
                element = layui.element,
                layer = layui.layer;

            var screen_size = {
                pc: [991, -1],
                pad: [768, 990],
                mobile: [0, 767]
            }

            var getDevice = function () {
                var width = $(window).width();
                for (var i in screen_size) {
                    var sizes = screen_size[i],
                        min = sizes[0],
                        max = sizes[1];
                    if (max == -1) max = width;
                    if (min <= width && max >= width) {
                        return i;
                    }
                }
                return null;
            }

            var isDevice = function (label) {
                return getDevice() == label;
            }

            var isMobile = function () {
                return isDevice('mobile');
            }

            var Tab = function (el) {
                this.el = el;
                this.urls = [];
            }

            Tab.prototype.content = function (src) {
                var iframe = document.createElement("iframe");
                iframe.setAttribute("frameborder", "0");
                iframe.setAttribute("src", src);
                iframe.setAttribute("data-id", this.urls.length);
                return iframe.outerHTML;
            };

            Tab.prototype.is = function (url) {
                return (this.urls.indexOf(url) !== -1)
            };

            Tab.prototype.add = function (title, url) {
                if (this.is(url)) return false;
                this.urls.push(url);
                element.tabAdd(this.el, {
                    title: title
                    , content: this.content(url)
                    , id: url
                });
                this.change(url);
            };

            Tab.prototype.change = function (url) {
                element.tabChange(this.el, url);
            };

            Tab.prototype.delete = function (url) {
                element.tabDelete(this.el, url);
            };

            Tab.prototype.onChange = function (callback) {
                element.on('tab(' + this.el + ')', callback);
            };

            Tab.prototype.onDelete = function (callback) {
                var self = this;
                element.on('tabDelete(' + this.el + ')', function (data) {
                    var i = data.index;
                    self.urls.splice(i, 1);
                    callback && callback(data);
                });
            };

            var Home = function () {
                var tabs = new Tab('tabs'), navItems = [];

                $('#Nav a').on('click', function (event) {
                    event.preventDefault();
                    var $this = $(this), url = $this.attr('href'),
                        title = $.trim($this.text());
                    if (url && url !== 'javascript:;') {
                        if (tabs.is(url)) {
                            tabs.change(url);
                        } else {
                            navItems.push($this);
                            tabs.add(title, url);
                        }
                    }
                    $this.closest('li.layui-nav-item')
                        .addClass('layui-nav-itemed')
                        .siblings()
                        .removeClass('layui-nav-itemed');
                });

                // 默认触发第一个子菜单的点击事件
                $('#Nav li.layui-nav-item:eq(0) > dl.layui-nav-child > dd > a:eq(0)').trigger('click');

                tabs.onChange(function (data) {
                    var i = data.index, $this = navItems[i];
                    if ($this && typeof $this === 'object') {
                        $('#Nav dd').removeClass('layui-this');
                        $this.parent('dd').addClass('layui-this');
                        $this.closest('li.layui-nav-item')
                            .addClass('layui-nav-itemed')
                            .siblings()
                            .removeClass('layui-nav-itemed');
                    }
                });

                tabs.onDelete(function (data) {
                    var i = data.index;
                    navItems.splice(i, 1);
                });

                this.slideSideBar();
            }

            Home.prototype.slideSideBar = function () {
                var $slideSidebar = $('.slide-sidebar'),
                    $pageContainer = $('.layui-body'),
                    $mobileMask = $('.mobile-mask');

                var isFold = false;
                $slideSidebar.click(function (e) {
                    e.preventDefault();
                    var $this = $(this), $icon = $this.find('i'),
                        $admin = $body.find('.layui-layout-admin');
                    var toggleClass = isMobile() ? 'fold-side-bar-xs' : 'fold-side-bar';
                    if ($icon.hasClass('ai-menufold')) {
                        $icon.removeClass('ai-menufold').addClass('ai-menuunfold');
                        $admin.addClass(toggleClass);
                        isFold = true;
                        if (isMobile()) $mobileMask.show();
                    } else {
                        $icon.removeClass('ai-menuunfold').addClass('ai-menufold');
                        $admin.removeClass(toggleClass);
                        isFold = false;
                        if (isMobile()) $mobileMask.hide();
                    }
                });

                var tipIndex;
                // 菜单收起后的模块信息小提示
                $('#Nav li > a').hover(function () {
                    var $this = $(this);
                    if (isFold) {
                        tipIndex = layer.tips($this.find('em').text(), $this);
                    }
                }, function () {
                    if (isFold && tipIndex) {
                        layer.close(tipIndex);
                        tipIndex = null
                    }
                })

                if (isMobile()) {
                    $mobileMask.click(function () {
                        $slideSidebar.trigger('click');
                    });
                }
            }

            exports('home', new Home);
        });
    </script>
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
                <li class="opt" id="confIn" runat="server">
                    <asp:Image ID="ImgIcon4" runat="server" ImageAlign="AbsMiddle" Height="16px" Width="16px" ImageUrl="~/Shared/Images/icon/configure_B.png" CssClass="icon" />
                    <font>管理设置</font>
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

        <div class="layui-layout layui-layout-admin">
            <div class="layui-side custom-admin">
                <ul id="Nav" class="layui-nav layui-nav-tree">
                    <li class="layui-nav-item">
                        <a href="javascript:;">
                            <i class="layui-icon">&#xe609;</i>
                            <em>主页</em>
                        </a>
                        <dl class="layui-nav-child">
                            <dd>
                                <a href="views/Console.aspx">控制台</a>
                            </dd>
                        </dl>
                    </li>
                    <li class="layui-nav-item" id="conf_As" runat="server">
                        <a href="javascript:;">
                            <i class="layui-icon">&#xe857;</i>
                            <em>组件</em>
                        </a>
                        <dl class="layui-nav-child">
                            <dd id="conf_Ap" runat="server">
                                <a href="views/Approval.aspx">事务审批</a>
                            </dd>

                            <dd id="conf_Ts" runat="server">
                                <a href="views/SetTime.aspx">时间配置</a>
                            </dd>
                        </dl>
                    </li>
                    <li class="layui-nav-item" id="conf_SM" runat="server">
                        <a href="javascript:;">
                            <i class="layui-icon">&#xe612;</i>
                            <em>员工管理</em>
                        </a>
                        <dl class="layui-nav-child">
                            <dd>
                                <a href="views/Users.aspx">员工档案</a>
                            </dd>
                            <dd>
                                <a href="views/Transfer.aspx">人事调整</a>
                            </dd>
                        </dl>
                    </li>
                    <li class="layui-nav-item" id="conf_CM" runat="server">
                        <a href="javascript:;">
                            <i class="layui-icon">&#xe62a;</i>
                            <em>企业管理</em>
                        </a>
                        <dl class="layui-nav-child">
                            <dd>
                                <a href="views/Department.aspx">部门管理</a>
                            </dd>
                            <dd>
                                <a href="views/Post.aspx">岗位管理</a>
                            </dd>
                        </dl>
                    </li>
                </ul>
            </div>
            <div class="layui-body">
                <%--嵌套页面--%>
                <div class="layui-tab app-container" lay-allowclose="true" lay-filter="tabs">
                    <ul id="appTabs" class="layui-tab-title custom-tab"><%--嵌套页面状态栏--%></ul>
                    <div id="appTabPage" class="layui-tab-content"><%--嵌套页面本体--%></div>
                </div>
            </div>
            <div class="mobile-mask"></div>
        </div>
    </div>
    <footer style="display: none;">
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