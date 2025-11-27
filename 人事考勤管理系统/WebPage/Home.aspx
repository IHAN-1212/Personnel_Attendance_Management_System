<%@ Page Language="C#" AutoEventWireup="true" CodeFile="Home.aspx.cs" Inherits="WebPage_Home" %>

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
    </style>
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
                <li class="opt">
                    <asp:Image ID="ImgIcon1" runat="server" ImageAlign="AbsMiddle" Height="16px" Width="16px" ImageUrl="~/Shared/Images/icon/home_A.png" CssClass="icon" />
                    <font>首页</font>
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

            #content {
                width: 100%;
                padding-bottom: 200px;
            }

                #content span {
                    float: left;
                    font-size: 30px;
                    border-left: 4px solid #2092da;
                    line-height: 30px;
                    text-indent: 10px;
                }

                #content img {
                    width: 300px;
                    height: 342px;
                    vertical-align: middle;
                }

                #content .sp {
                    width: 500px;
                    padding-top: 140px;
                    text-align: left;
                }

                #content .large.btn_cp {
                    height: 32px;
                    width: 32px;
                    border-radius: 100%;
                    float: left;
                    cursor: pointer;
                    margin-left: 10px;
                }

            .blue.btn_cp {
                background: url(../Shared/Images/home/btn_cp_1.png);
            }

                .blue.btn_cp:hover {
                    background: url(../Shared/Images/home/btn_cp_2.png);
                }

            .orange.btn_cp {
                background: url(../Shared/Images/home/btn_cp_5.png);
            }

            .purple.btn_cp {
                background: url(../Shared/Images/home/btn_cp_7.png);
            }

            .green.btn_cp {
                background: url(../Shared/Images/home/btn_cp_3.png);
            }

            .orange.btn_cp:hover {
                background: url(../Shared/Images/home/btn_cp_6.png);
            }

            .purple.btn_cp:hover {
                background: url(../Shared/Images/home/btn_cp_8.png);
            }

            .green.btn_cp:hover {
                background: url(../Shared/Images/home/btn_cp_4.png);
            }
        </style>
        <div id="title">
            <p>基于ASP.NET的人事考勤管理系统&nbsp;>&nbsp;首页</p>
        </div>
        <br />
        <table style="margin: 0 auto; text-align: center; vertical-align: middle;">
            <tr>
                <td>
                    <img src="../Shared/Images/home/cpji_1.png" />
                </td>
                <td class="sp">
                    <span>智慧政务</span>
                    <a class="large blue btn_cp"></a>
                    <br />
                    <br />
                    <p>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Xmas Studio以“放、管、服”为方向、以“一号、一窗、一网”为架构、以“大平台、大数据、大系统”为指导，提供综合型“互联网+政务服务”系统平台和解决方案。Xmas Studio创新推出“一省一窗、异地通办”的全新互联网+政务服务平台，将“一窗”从省、市、县延伸至乡镇、社区，实现一省政务服务五级一窗受理、集成服务、分类审批、一窗出件。
                    </p>
                </td>
            </tr>
            <tr>
                <td class="sp">
                    <span>智慧政法</span>
                    <a class="large orange btn_cp"></a>
                    <br />
                    <br />
                    <p>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;智慧政法服务围绕“深化社会治理，助力司法改革”，以服务于司法为民、服务于司法管理、服务于司法办案人员和司法办案工作为业务目标，在安全自助可控基础上，结合大数据、云计算、移动互联等方面的先进技术经验，打造开放、集成、共享、智能的“智慧政法”、“智慧法院”、“智慧检务”系列解决方案，不断为政法机关提供差异化、智能化、创新型产品，为全国十多个省份逾百家政法单位提供优质服务。
                    </p>
                </td>
                <td>
                    <img src="../Shared/Images/home/cpji_2.png" /></td>
            </tr>
            <tr>
                <td>
                    <img src="../Shared/Images/home/cpji_3.png" /></td>
                <td class="sp">
                    <span>智慧社区</span>
                    <a class="large purple btn_cp"></a>
                    <br />
                    <br />
                    <p>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;Xmas Studio智慧社区综合解决方案围绕“一核多元共治”治理模式，赋予社区基层治理权限，加快社区服务与治理创新，针对社会治理、公共安全、公共服务、民生服务等领域，提供了基于大数据、AI、云计算和物联网等技术手段搭建智慧社区治理与服务的建设与运营体系，解决了社会治理难协同、公共安全难感知、公共服务难精准和民生化服务难整合的诸多难题，全面提升了社区居民对美好生活的需求，着力打造管理精细化、服务人文化、运行社会化、手段信息化、技术现代化的“共建、共治、共享”智慧社区的愿景与目标，助力推动基层治理体系和治理能力现代化。
                    </p>
                </td>
            </tr>
            <tr>
                <td class="sp">
                    <span>智慧公安</span>
                    <a class="large green btn_cp"></a>
                    <br />
                    <br />
                    <p>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;智慧公安以公共安全大数据智能化建设应用为核心能力，聚焦数据融合共享与高端集成服务，专注于智能感知数据采集传输与治理、视频图像AI中台与数据中台、警务实战应用产品的研究与开发，为公共安全建设提供公安、海洋、军工等行业综合解决方案。
                    </p>
                </td>
                <td>
                    <img src="../Shared/Images/home/cpji_4.png" /></td>
            </tr>
            <tr>
                <td>
                    <img src="../Shared/Images/home/cpji_5.png" /></td>
                <td class="sp">
                    <span>数据治理</span>
                    <a class="large orange btn_cp"></a>
                    <br />
                    <br />
                    <p>
                        &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;太极数智数据治理业务涵盖政务大数据治理、智慧发改、企业服务、互联网+监督监管和智慧终端等五大领域，向社会提供城市智脑、企业营商环境优化、数字经济分析和行业数据服务等综合解决方案，全面赋能“数字城市”建设。
                    </p>
                </td>
            </tr>
        </table>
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