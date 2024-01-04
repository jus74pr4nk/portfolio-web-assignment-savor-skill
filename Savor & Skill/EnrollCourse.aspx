<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="EnrollCourse.aspx.cs" Inherits="Savor___Skill.EnrollCourse" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style6 {
            width: 20px;
        }
        .auto-style7 {
            width: 192px;
        }
        .auto-style8 {
            width: 18px;
        }
        .auto-style9 {
            width: 191px;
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
            <td colspan="3" style="vertical-align: top">
                <hr />
                <br />
                <br />
            </td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">Bread</td>
            <td class="auto-style6" style="vertical-align: top">:</td>
            <td>
                <asp:CheckBoxList ID="cblBreadList" runat="server" DataSourceID="sdsBreadSchedule" DataTextField="Bread_Schedule" DataValueField="scheduleID" OnDataBound="cblBreadList_DataBound" OnSelectedIndexChanged="cblBreadList_SelectedIndexChanged" AutoPostBack="True">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsBreadSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT { fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT(Course.courseTitle, ' Date: ') }, CAST(Schedule.courseDate AS VARCHAR)) }, ' Time: ') }, Schedule.courseTime) }, ' Number of Seat Left: ') }, CAST(Schedule.noSeatLeft AS VARCHAR)) }, ' Price: RM ') }, CAST(CAST(Course.coursePrice AS decimal(10 , 2)) AS VARCHAR)) } AS Bread_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Bread') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available')"></asp:SqlDataSource>
                <asp:SqlDataSource ID="sdsBreadRepeater" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Course.courseTitle, Schedule.courseDate, Schedule.courseTime, Schedule.noSeatLeft, Course.coursePrice, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Bread') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Available')"></asp:SqlDataSource>
                <asp:Label ID="lblBreadNoCourse" runat="server" Text="Currently there is no course available in bread category." Visible="False"></asp:Label>
            </td>
        </tr>
        <tr>
            <td colspan="3" style="vertical-align: top">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">Cake</td>
            <td class="auto-style6" style="vertical-align: top">:</td>
            <td>
                <asp:CheckBoxList ID="cblCakeList" runat="server" DataSourceID="sdsCakeSchedule" DataTextField="Cake_Schedule" DataValueField="scheduleID" OnDataBound="cblCakeList_DataBound" OnSelectedIndexChanged="cblCakeList_SelectedIndexChanged" AutoPostBack="True">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsCakeSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Cake_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Cake') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Opened')"></asp:SqlDataSource>
                <asp:Label ID="lblCakeNoCourse" runat="server" Text="Currently there is no course available in cake category." Visible="False"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">&nbsp;</td>
            <td class="auto-style6" style="vertical-align: top">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">Cookie</td>
            <td class="auto-style6" style="vertical-align: top">:</td>
            <td>
                <asp:CheckBoxList ID="cblCookieList" runat="server" DataSourceID="sdsCookieSchedule" DataTextField="Cookie_Schedule" DataValueField="scheduleID" OnDataBound="cblCookieList_DataBound" OnSelectedIndexChanged="cblCookieList_SelectedIndexChanged" AutoPostBack="True">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsCookieSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Cookie_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Cookie') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Opened')"></asp:SqlDataSource>
                <asp:Label ID="lblCookieNoCourse" runat="server" Text="Currently there is no course available in cookie category." Visible="False"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">&nbsp;</td>
            <td class="auto-style6" style="vertical-align: top">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">Dessert</td>
            <td class="auto-style6" style="vertical-align: top">:</td>
            <td>
                <asp:CheckBoxList ID="cblDessertList" runat="server" DataSourceID="sdsDessertSchedule" DataTextField="Dessert_Schedule" DataValueField="scheduleID" OnDataBound="cblDessertList_DataBound" OnSelectedIndexChanged="cblDessertList_SelectedIndexChanged" AutoPostBack="True">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsDessertSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Dessert_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Dessert') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Opened')"></asp:SqlDataSource>
                <asp:Label ID="lblDessertNoCourse" runat="server" Text="Currently there is no course available in dessert category." Visible="False"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">&nbsp;</td>
            <td class="auto-style6" style="vertical-align: top">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">Main Dish</td>
            <td class="auto-style6" style="vertical-align: top">:</td>
            <td>
                <asp:CheckBoxList ID="cblMainDishList" runat="server" DataSourceID="sdsMainDishSchedule" DataTextField="Main_Dish_Schedule" DataValueField="scheduleID" OnDataBound="cblMainDishList_DataBound" OnSelectedIndexChanged="cblMainDishList_SelectedIndexChanged" AutoPostBack="True">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsMainDishSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Main_Dish_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Main Dish') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Opened')"></asp:SqlDataSource>
                <asp:Label ID="lblMainDishNoCourse" runat="server" Text="Currently there is no course available in main dish category." Visible="False"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">&nbsp;</td>
            <td class="auto-style6" style="vertical-align: top">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">Side Dish</td>
            <td class="auto-style6" style="vertical-align: top">:</td>
            <td>
                <asp:CheckBoxList ID="cblSideDishList" runat="server" DataSourceID="sdsSideDishSchedule" DataTextField="Side_Dish_Schedule" DataValueField="scheduleID" OnDataBound="cblSideDishList_DataBound" OnSelectedIndexChanged="cblSideDishList_SelectedIndexChanged" AutoPostBack="True">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsSideDishSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)), ' Price: RM '), CAST(CAST(Course.coursePrice AS decimal(10,2)) AS VARCHAR)) AS Side_Dish_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Side Dish') AND (Schedule.noSeatLeft &gt; 0) AND (Schedule.status = 'Opened')"></asp:SqlDataSource>
                <asp:Label ID="lblSideDishNoCourse" runat="server" Text="Currently there is no course available in side dish category." Visible="False"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style9" style="vertical-align: top">&nbsp;</td>
            <td class="auto-style6" style="vertical-align: top">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td style="vertical-align: top" colspan="3">Repeater<br />
                <asp:Repeater ID="breadRepeater" runat="server" DataSourceID="sdsBreadRepeater">
                    <HeaderTemplate>      
    <table style="border:1px solid #0000FF; width:500px" cellpadding="0">  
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
                    Course Title:  <asp:Label ID="lblCourseName" runat="server" Text='<%#Eval("courseTitle") %>' Font-Bold="true"/>  
                </td>  
            </tr>  
        </table>  
        </td>  
    </tr>  
    <tr>  
        <td>
            Course Date: <asp:Label ID="lblCourseDate" runat="server" Text='<%# Convert.ToDateTime(Eval("courseDate")).ToString("dd/MM/yyyy") %>'/>  
        </td>  
    </tr>
    <tr>  
    <td>
        Course Time: <asp:Label ID="lblCourseTime" runat="server" Text='<%#Eval("courseTime") %>'/>  
    </td>  
</tr>
    <tr>  
        <td>  
            Number of Seat Left: <asp:Label ID="lblNoSeatLeft" runat="server" Text='<%#Eval("noSeatLeft") %>'/>
        </td>  
    </tr>
    <tr>  
    <td>  
        Price: RM <asp:Label ID="lblCoursePrice" runat="server" Text='<%#Eval("coursePrice") %>'/>
    </td>  
</tr>
    <tr>
        <td>
            <asp:CheckBox ID="breadCheckBox" runat="server" /><asp:Label ID="lblCheckThis" runat="server" Text="Enroll this course"></asp:Label>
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
            </td>
        </tr>
    </table>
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
