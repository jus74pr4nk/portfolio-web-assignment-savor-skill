<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="EnrollCourse.aspx.cs" Inherits="Savor___Skill.EnrollCourse" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style6 {
            width: 249px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table style="width:100%;">
        <tr>
            <td colspan="3"><h4>Enroll to Course</h4></td>
        </tr>
        <tr>
            <td colspan="3">Choose the course you want to enroll for...</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        </table>
    <br />
    <table style="width:100%;">
        <tr>
            <td class="auto-style6">Bread</td>
            <td>
                <asp:CheckBoxList ID="cblBreadList" runat="server" DataSourceID="sdsBreadSchedule" DataTextField="Bread_Schedule" DataValueField="scheduleID">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsBreadSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" OnSelecting="SqlDataSource1_Selecting" ProviderName="System.Data.SqlClient" SelectCommand="SELECT { fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT({ fn CONCAT(Course.courseTitle, ' Date: ') }, CAST(Schedule.courseDate AS VARCHAR)) }, ' Time: ') }, Schedule.courseTime) }, ' Number of Seat Left: ') }, CAST(Schedule.noSeatLeft AS VARCHAR)) } AS Bread_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Bread') AND (Schedule.noSeatLeft &gt; 0)"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Cake</td>
            <td>
                <asp:CheckBoxList ID="cblCakeList" runat="server" DataSourceID="sdsCakeSchedule" DataTextField="Cake_Schedule" DataValueField="scheduleID">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsCakeSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)) AS Cake_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Cake') AND (Schedule.noSeatLeft &gt; 0)"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Cookie</td>
            <td>
                <asp:CheckBoxList ID="cblCookieList" runat="server" DataSourceID="sdsCookieSchedule" DataTextField="Cookie_Schedule" DataValueField="scheduleID">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsCookieSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)) AS Cookie_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Cookie') AND (Schedule.noSeatLeft &gt; 0)"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Dessert</td>
            <td>
                <asp:CheckBoxList ID="cblDessertList" runat="server" DataSourceID="sdsDessertSchedule" DataTextField="Dessert_Schedule" DataValueField="scheduleID">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsDessertSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)) AS Dessert_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Dessert') AND (Schedule.noSeatLeft &gt; 0)"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Main Dish</td>
            <td>
                <asp:CheckBoxList ID="cblMainDishList" runat="server" DataSourceID="sdsMainDishSchedule" DataTextField="Main_Dish_Schedule" DataValueField="scheduleID">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsMainDishSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)) AS Main_Dish_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Main Dish') AND (Schedule.noSeatLeft &gt; 0)"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Side Dish</td>
            <td>
                <asp:CheckBoxList ID="cblSideDishList" runat="server" DataSourceID="sdsSideDishSchedule" DataTextField="Side_Dish_Schedule" DataValueField="scheduleID">
                </asp:CheckBoxList>
                <asp:SqlDataSource ID="sdsSideDishSchedule" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(CONCAT(Course.courseTitle, ' Date: '), CAST(Schedule.courseDate AS VARCHAR)), ' Time: '), Schedule.courseTime), ' Number of Seat Left: '), CAST(Schedule.noSeatLeft AS VARCHAR)) AS Side_Dish_Schedule, Schedule.scheduleID FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID WHERE (Course.category = 'Side Dish') AND (Schedule.noSeatLeft &gt; 0)"></asp:SqlDataSource>
            </td>
        </tr>
    </table>
    <br />
    <br />
    <asp:Button ID="btnEnroll" runat="server" Text="Enroll" />
&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" />
</asp:Content>
