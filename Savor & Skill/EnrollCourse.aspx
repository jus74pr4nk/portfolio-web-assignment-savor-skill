<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="EnrollCourse.aspx.cs" Inherits="Savor___Skill.EnrollCourse" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style7 {
            width: 192px;
        }
        .auto-style8 {
            width: 18px;
        }
        
         .Title h2 {
            
            font-size: 50px;
         }

        .Title{
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: #345C75;
            font-family: sans-serif;
            padding-bottom:30px;

        }

        hr{
            background: #345C75;
            height: 5px;
            border:0;
            margin:15px auto;
            width: 60%;
        }

        .explore-button {
            background-color: #FF4081;
            color: #FFFBE5;
            border: none;
            padding: 12px 24px;
            font-size: 18px;
            cursor: pointer;
            border-radius: 8px;
        }
        .explore-button:hover {
            background-color: #FF99CC;
        }

        .Enroll{
            font-family: sans-serif;
        }
        .auto-style10 {
            height: 437px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
    <div class="Enroll">
    <div class="Title"> 
    <h2>Enroll to Course</h2>
    
     <hr> 
    </div>
    <table style="width:100%;">
        
        <tr>
            <td style="text-align: center; color:#FF4081; font-size:xx-large;">Choose the course you want to enroll for...</td>
        </tr>
        </table>
    <table style="width:100%;">
        <tr>
            <td style="vertical-align: top">
                <hr />
            </td>
        </tr>
        </table>
        <asp:CheckBoxList ID="cblBreadList" runat="server" DataSourceID="sdsBreadSchedule" DataTextField="Bread_Schedule" DataValueField="scheduleID" OnDataBound="cblBreadList_DataBound" OnSelectedIndexChanged="cblBreadList_SelectedIndexChanged" AutoPostBack="True" Visible="False">
</asp:CheckBoxList>
<asp:SqlDataSource ID="sdsBreadSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT { fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT(Course.foodName, ' Date: ') }, CAST(Schedule.courseDate AS VARCHAR)) }, ' Time: ') }, Schedule.courseTime) }, ' Number of Seat Left: ') }, CAST(Schedule.noSeatLeft AS VARCHAR)) }, ' Price: RM ') }, CAST(CAST(Course.coursePrice AS decimal(10 , 2)) AS VARCHAR)) } AS Bread_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Bread') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
<asp:SqlDataSource ID="sdsBreadRepeater" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Course.foodName, Schedule.courseDate, Schedule.courseTime, Schedule.noSeatLeft, Course.coursePrice, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Bread') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>

<asp:CheckBoxList ID="cblCakeList" runat="server" DataSourceID="sdsCakeSchedule" DataTextField="Cake_Schedule" DataValueField="scheduleID" OnDataBound="cblCakeList_DataBound" OnSelectedIndexChanged="cblCakeList_SelectedIndexChanged" AutoPostBack="True" Visible="False">
</asp:CheckBoxList>
<asp:SqlDataSource ID="sdsCakeSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.foodName, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Cake_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Cake') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
<asp:SqlDataSource ID="sdsCakeRepeater" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Course.foodName, Schedule.courseDate, Schedule.courseTime, Schedule.noSeatLeft, Course.coursePrice, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Cake') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
        
<asp:CheckBoxList ID="cblCookieList" runat="server" DataSourceID="sdsCookieSchedule" DataTextField="Cookie_Schedule" DataValueField="scheduleID" OnDataBound="cblCookieList_DataBound" OnSelectedIndexChanged="cblCookieList_SelectedIndexChanged" AutoPostBack="True" Visible="False">
</asp:CheckBoxList>
<asp:SqlDataSource ID="sdsCookieSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.foodName, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Cookie_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Cookie') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
<asp:SqlDataSource ID="sdsCookieRepeater" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Course.foodName, Schedule.courseDate, Schedule.courseTime, Schedule.noSeatLeft, Course.coursePrice, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Cookie') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
        
<asp:CheckBoxList ID="cblDessertList" runat="server" DataSourceID="sdsDessertSchedule" DataTextField="Dessert_Schedule" DataValueField="scheduleID" OnDataBound="cblDessertList_DataBound" OnSelectedIndexChanged="cblDessertList_SelectedIndexChanged" AutoPostBack="True" Visible="False">
</asp:CheckBoxList>
<asp:SqlDataSource ID="sdsDessertSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.foodName, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Dessert_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Dessert') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
<asp:SqlDataSource ID="sdsDessertRepeater" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Course.foodName, Schedule.courseDate, Schedule.courseTime, Schedule.noSeatLeft, Course.coursePrice, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Dessert') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
        
<asp:CheckBoxList ID="cblMainDishList" runat="server" DataSourceID="sdsMainDishSchedule" DataTextField="Main_Dish_Schedule" DataValueField="scheduleID" OnDataBound="cblMainDishList_DataBound" OnSelectedIndexChanged="cblMainDishList_SelectedIndexChanged" AutoPostBack="True" Visible="False">
</asp:CheckBoxList>
<asp:SqlDataSource ID="sdsMainDishSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.foodName, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Main_Dish_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Main Dish') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
<asp:SqlDataSource ID="sdsMainDishRepeater" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Course.foodName, Schedule.courseDate, Schedule.courseTime, Schedule.noSeatLeft, Course.coursePrice, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Main Dish') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
        
<asp:CheckBoxList ID="cblSideDishList" runat="server" DataSourceID="sdsSideDishSchedule" DataTextField="Side_Dish_Schedule" DataValueField="scheduleID" OnDataBound="cblSideDishList_DataBound" OnSelectedIndexChanged="cblSideDishList_SelectedIndexChanged" AutoPostBack="True" Visible="False">
</asp:CheckBoxList>
<asp:SqlDataSource ID="sdsSideDishSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.foodName, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Side_Dish_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Side Dish') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
<asp:SqlDataSource ID="sdsSideDishRepeater" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30;Encrypt=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Course.foodName, Schedule.courseDate, Schedule.courseTime, Schedule.noSeatLeft, Course.coursePrice, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Side Dish') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available') AND (Schedule.courseDate &gt; GETDATE())"></asp:SqlDataSource>
        If you want to enroll to the course, tick the corresponding check box.<br />
                        <table style="width:100%;">
                    
                    <tr>
                        <td></td>
                        <td style="vertical-align: text-top">
                <asp:Repeater ID="breadRepeater" runat="server" DataSourceID="sdsBreadRepeater">
                    <HeaderTemplate>      
    <table style="border:1px solid #0000FF; width:100%" cellpadding="0">  
        <tr style="background-color:#FF6600; color:#000000; font-size: large; font-weight: bold;">  
            <td colspan="2">  
                <b>Bread</b>
            </td>  
        </tr>  
</HeaderTemplate>  
<ItemTemplate>  
    <tr style="background-color:#EBEFF0">  
        <td>  
            <table style="background-color:#EBEFF0;border-top:1px dotted #df5015; width:500px" >  
            <tr>  
                <td>
                    Food:  <asp:Label ID="lblBreadCourseName" runat="server" Text='<%#Eval("foodName") %>' Font-Bold="true"/>  
                </td>  
            </tr>  
        </table>  
        </td>  
    </tr>  
    <tr>  
        <td>
            Course Date: <asp:Label ID="lblBreadCourseDate" runat="server" Text='<%# Convert.ToDateTime(Eval("courseDate")).ToString("dd/MM/yyyy") %>'/>  
        </td>  
    </tr>
    <tr>  
    <td>
        Course Time: <asp:Label ID="lblBreadCourseTime" runat="server" Text='<%#Eval("courseTime") %>'/>  
    </td>  
</tr>
    <tr>  
        <td>  
            Number of Seat Left: <asp:Label ID="lblBreadNoSeatLeft" runat="server" Text='<%#Eval("noSeatLeft") %>'/>
        </td>  
    </tr>
    <tr>  
    <td>  
        Price: RM <asp:Label ID="lblBreadCoursePrice" runat="server" Text='<%#Eval("coursePrice") %>'/>
    </td>  
</tr>
    <tr>
        <td>
            <asp:CheckBox ID="breadCheckBox" runat="server" /><asp:Label ID="lblBreadCheckThis" runat="server" Text="Enroll this course"></asp:Label>
        </td>
    </tr>
    <tr>  
        <td colspan="2"><br /></td>  
    </tr>  
</ItemTemplate>  
<FooterTemplate>  
</table>  
</FooterTemplate>
                </asp:Repeater>
                            <br />
                <asp:Label ID="lblBreadNoCourse" runat="server" Text="Currently there is no course available in bread category." Visible="False"></asp:Label>
                            <br />

                        </td>
                        <td>
                            &nbsp;</td>
                        <td style="vertical-align: text-top">
                <asp:Repeater ID="cakeRepeater" runat="server" DataSourceID="sdsCakeRepeater">
                    <HeaderTemplate>      
    <table style="border:1px solid #0000FF; width:100%" cellpadding="0">  
        <tr style="background-color:#FF6600; color:#000000; font-size: large; font-weight: bold;">  
            <td colspan="2">  
                <b>Cake</b>
            </td>  
        </tr>  
</HeaderTemplate>  
<ItemTemplate>  
    <tr style="background-color:#EBEFF0">  
        <td>  
            <table style="background-color:#EBEFF0;border-top:1px dotted #df5015; width:500px" >  
            <tr>  
                <td>
                    Food:  <asp:Label ID="lblCakeCourseName" runat="server" Text='<%#Eval("foodName") %>' Font-Bold="true"/>  
                </td>  
            </tr>  
        </table>  
        </td>  
    </tr>  
    <tr>  
        <td>
            Course Date: <asp:Label ID="lblCakeCourseDate" runat="server" Text='<%# Convert.ToDateTime(Eval("courseDate")).ToString("dd/MM/yyyy") %>'/>  
        </td>  
    </tr>
    <tr>  
    <td>
        Course Time: <asp:Label ID="lblCakeCourseTime" runat="server" Text='<%#Eval("courseTime") %>'/>  
    </td>  
</tr>
    <tr>  
        <td>  
            Number of Seat Left: <asp:Label ID="lblCakeNoSeatLeft" runat="server" Text='<%#Eval("noSeatLeft") %>'/>
        </td>  
    </tr>
    <tr>  
    <td>  
        Price: RM <asp:Label ID="lblCakeCoursePrice" runat="server" Text='<%#Eval("coursePrice") %>'/>
    </td>  
</tr>
    <tr>
        <td>
            <asp:CheckBox ID="cakeCheckBox" runat="server" /><asp:Label ID="lblCakeCheckThis" runat="server" Text="Enroll this course"></asp:Label>
        </td>
    </tr>
    <tr>  
        <td colspan="2"><br /></td>  
    </tr>  
</ItemTemplate>  
<FooterTemplate>  
</table>  
</FooterTemplate>
                </asp:Repeater>
                            <br />
                <asp:Label ID="lblCakeNoCourse" runat="server" Text="Currently there is no course available in cake category." Visible="False"></asp:Label>

                        </td>
                        <td>
                            &nbsp;</td>
                    </tr>
                    
                    </table>
                    <br />
        <table style="width:100%;">
            <tr>
                <td>&nbsp;</td>
                <td style="vertical-align: text-top">
                <asp:Repeater ID="cookieRepeater" runat="server" DataSourceID="sdsCookieRepeater">
                    <HeaderTemplate>      
    <table style="border:1px solid #0000FF; width:100%" cellpadding="0">  
        <tr style="background-color:#FF6600; color:#000000; font-size: large; font-weight: bold;">  
            <td colspan="2">  
                <b>Cookie</b>
            </td>  
        </tr>  
</HeaderTemplate>  
<ItemTemplate>  
    <tr style="background-color:#EBEFF0">  
        <td>  
            <table style="background-color:#EBEFF0;border-top:1px dotted #df5015; width:500px" >  
            <tr>  
                <td>
                    Food:  <asp:Label ID="lblCookieCourseName" runat="server" Text='<%#Eval("foodName") %>' Font-Bold="true"/>  
                </td>  
            </tr>  
        </table>  
        </td>  
    </tr>  
    <tr>  
        <td>
            Course Date: <asp:Label ID="lblCookieCourseDate" runat="server" Text='<%# Convert.ToDateTime(Eval("courseDate")).ToString("dd/MM/yyyy") %>'/>  
        </td>  
    </tr>
    <tr>  
    <td>
        Course Time: <asp:Label ID="lblCookieCourseTime" runat="server" Text='<%#Eval("courseTime") %>'/>  
    </td>  
</tr>
    <tr>  
        <td>  
            Number of Seat Left: <asp:Label ID="lblCookieNoSeatLeft" runat="server" Text='<%#Eval("noSeatLeft") %>'/>
        </td>  
    </tr>
    <tr>  
    <td>  
        Price: RM <asp:Label ID="lblCookieCoursePrice" runat="server" Text='<%#Eval("coursePrice") %>'/>
    </td>  
</tr>
    <tr>
        <td>
            <asp:CheckBox ID="cookieCheckBox" runat="server" /><asp:Label ID="lblCookieCheckThis" runat="server" Text="Enroll this course"></asp:Label>
        </td>
    </tr>
    <tr>  
        <td colspan="2"><br /></td>  
    </tr>  
</ItemTemplate>  
<FooterTemplate>  
</table>  
</FooterTemplate>
                </asp:Repeater>
                    <br />
                <asp:Label ID="lblCookieNoCourse" runat="server" Text="Currently there is no course available in cookie category." Visible="False"></asp:Label>
                        <br />

                        </td>
                <td>&nbsp;</td>
                <td style="vertical-align: text-top">
                <asp:Repeater ID="dessertRepeater" runat="server" DataSourceID="sdsDessertRepeater">
                    <HeaderTemplate>      
    <table style="border:1px solid #0000FF; width:100%" cellpadding="0">  
        <tr style="background-color:#FF6600; color:#000000; font-size: large; font-weight: bold;">  
            <td colspan="2">  
                <b>Dessert</b>
            </td>  
        </tr>  
</HeaderTemplate>  
<ItemTemplate>  
    <tr style="background-color:#EBEFF0">  
        <td>  
            <table style="background-color:#EBEFF0;border-top:1px dotted #df5015; width:500px" >  
            <tr>  
                <td>
                    Food:  <asp:Label ID="lblDessertCourseName" runat="server" Text='<%#Eval("foodName") %>' Font-Bold="true"/>  
                </td>  
            </tr>  
        </table>  
        </td>  
    </tr>  
    <tr>  
        <td>
            Course Date: <asp:Label ID="lblDessertCourseDate" runat="server" Text='<%# Convert.ToDateTime(Eval("courseDate")).ToString("dd/MM/yyyy") %>'/>  
        </td>  
    </tr>
    <tr>  
    <td>
        Course Time: <asp:Label ID="lblDessertCourseTime" runat="server" Text='<%#Eval("courseTime") %>'/>  
    </td>  
</tr>
    <tr>  
        <td>  
            Number of Seat Left: <asp:Label ID="lblDessertNoSeatLeft" runat="server" Text='<%#Eval("noSeatLeft") %>'/>
        </td>  
    </tr>
    <tr>  
    <td>  
        Price: RM <asp:Label ID="lblDessertCoursePrice" runat="server" Text='<%#Eval("coursePrice") %>'/>
    </td>  
</tr>
    <tr>
        <td>
            <asp:CheckBox ID="dessertCheckBox" runat="server" /><asp:Label ID="lblDessertCheckThis" runat="server" Text="Enroll this course"></asp:Label>
        </td>
    </tr>
    <tr>  
        <td colspan="2"><br /></td>  
    </tr>  
</ItemTemplate>  
<FooterTemplate>  
</table>  
</FooterTemplate>
                </asp:Repeater>
                    <br />
                <asp:Label ID="lblDessertNoCourse" runat="server" Text="Currently there is no course available in dessert category." Visible="False"></asp:Label>

                        </td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <br />
        <table style="width:100%;">
            <tr>
                <td>&nbsp;</td>
                <td style="vertical-align: text-top">
                <asp:Repeater ID="mainDishRepeater" runat="server" DataSourceID="sdsMainDishRepeater">
                    <HeaderTemplate>      
    <table style="border:1px solid #0000FF; width:100%" cellpadding="0">  
        <tr style="background-color:#FF6600; color:#000000; font-size: large; font-weight: bold;">  
            <td colspan="2">  
                <b>Main Dish</b>
            </td>  
        </tr>  
</HeaderTemplate>  
<ItemTemplate>  
    <tr style="background-color:#EBEFF0">  
        <td>  
            <table style="background-color:#EBEFF0;border-top:1px dotted #df5015; width:500px" >  
            <tr>  
                <td>
                    Food:  <asp:Label ID="lblMainDishCourseName" runat="server" Text='<%#Eval("foodName") %>' Font-Bold="true"/>  
                </td>  
            </tr>  
        </table>  
        </td>  
    </tr>  
    <tr>  
        <td>
            Course Date: <asp:Label ID="lblMainDishCourseDate" runat="server" Text='<%# Convert.ToDateTime(Eval("courseDate")).ToString("dd/MM/yyyy") %>'/>  
        </td>  
    </tr>
    <tr>  
    <td>
        Course Time: <asp:Label ID="lblMainDishCourseTime" runat="server" Text='<%#Eval("courseTime") %>'/>  
    </td>  
</tr>
    <tr>  
        <td>  
            Number of Seat Left: <asp:Label ID="lblMainDishNoSeatLeft" runat="server" Text='<%#Eval("noSeatLeft") %>'/>
        </td>  
    </tr>
    <tr>  
    <td>  
        Price: RM <asp:Label ID="lblMainDishCoursePrice" runat="server" Text='<%#Eval("coursePrice") %>'/>
    </td>  
</tr>
    <tr>
        <td>
            <asp:CheckBox ID="mainDishCheckBox" runat="server" /><asp:Label ID="lblMainDishCheckThis" runat="server" Text="Enroll this course"></asp:Label>
        </td>
    </tr>
    <tr>  
        <td colspan="2"><br /></td>  
    </tr>  
</ItemTemplate>  
<FooterTemplate>  
</table>  
</FooterTemplate>
                </asp:Repeater>
                    <br />
                <asp:Label ID="lblMainDishNoCourse" runat="server" Text="Currently there is no course available in main dish category." Visible="False"></asp:Label>

                        </td>
                <td>&nbsp;</td>
                <td style="vertical-align: text-top">
                <asp:Repeater ID="sideDishRepeater" runat="server" DataSourceID="sdsSideDishRepeater">
                    <HeaderTemplate>      
    <table style="border:1px solid #0000FF; width:100%" cellpadding="0">  
        <tr style="background-color:#FF6600; color:#000000; font-size: large; font-weight: bold;">  
            <td colspan="2">  
                <b>Side Dish</b>
            </td>  
        </tr>  
</HeaderTemplate>  
<ItemTemplate>  
    <tr style="background-color:#EBEFF0">  
        <td>  
            <table style="background-color:#EBEFF0;border-top:1px dotted #df5015; width:500px" >  
            <tr>  
                <td>
                    Food:  <asp:Label ID="lblSideDishCourseName" runat="server" Text='<%#Eval("foodName") %>' Font-Bold="true"/>  
                </td>  
            </tr>  
        </table>  
        </td>  
    </tr>  
    <tr>  
        <td>
            Course Date: <asp:Label ID="lblSideDishCourseDate" runat="server" Text='<%# Convert.ToDateTime(Eval("courseDate")).ToString("dd/MM/yyyy") %>'/>  
        </td>  
    </tr>
    <tr>  
    <td>
        Course Time: <asp:Label ID="lblSideDishCourseTime" runat="server" Text='<%#Eval("courseTime") %>'/>  
    </td>  
</tr>
    <tr>  
        <td>  
            Number of Seat Left: <asp:Label ID="lblSideDishNoSeatLeft" runat="server" Text='<%#Eval("noSeatLeft") %>'/>
        </td>  
    </tr>
    <tr>  
    <td>  
        Price: RM <asp:Label ID="lblSideDishCoursePrice" runat="server" Text='<%#Eval("coursePrice") %>'/>
    </td>  
</tr>
    <tr>
        <td>
            <asp:CheckBox ID="sideDishCheckBox" runat="server" /><asp:Label ID="lblSideDishCheckThis" runat="server" Text="Enroll this course"></asp:Label>
        </td>
    </tr>
    <tr>  
        <td colspan="2"><br /></td>  
    </tr>  
</ItemTemplate>  
<FooterTemplate>  
</table>  
</FooterTemplate>
                </asp:Repeater>
                        <br />
                <asp:Label ID="lblSideDishNoCourse" runat="server" Text="Currently there is no course available in side dish category." Visible="False"></asp:Label>

                        </td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <br />
    <br />
    <table style="width:100%;">
        <tr>
            <td class="auto-style7">Selected Course</td>
            <td class="auto-style8">:</td>
            <td>
                <asp:Label ID="lblSelectedCourse" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style7">Note</td>
            <td class="auto-style8">:</td>
            <td>
                <asp:Label ID="lblNoOfCourse" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style7">
                &nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td>
                <asp:Label ID="lblTotal" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td>
                <asp:Label ID="lblAlreadyEnroll" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td>
    <asp:Button ID="btnEnroll" runat="server" Text="Enroll" OnClick="btnEnroll_Click" CssClass="explore-button"/>
&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" CssClass="explore-button"/>
            </td>
        </tr>
        <tr>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td>
                <asp:Label ID="lblNoCourseSelected" runat="server" ForeColor="Red" Text="* You cannot enroll 0 course." Visible="False"></asp:Label>
                <br />
                <asp:Label ID="lblProceed" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style7">&nbsp;</td>
            <td class="auto-style8">&nbsp;</td>
            <td>
                <asp:Button ID="btnProceed" runat="server" Enabled="False" OnClick="btnProceed_Click" PostBackUrl="~/Payment.aspx" Text="Proceed" CssClass="explore-button"/>
            </td>
        </tr>
    </table>
    <br />
        </div>
    </asp:Content>
