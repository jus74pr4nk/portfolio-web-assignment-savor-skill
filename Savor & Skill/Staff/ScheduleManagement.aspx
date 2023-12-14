<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ScheduleManagement.aspx.cs" Inherits="Savor___Skill.Staff.ScheduleManagement" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
    <style type="text/css">
        .auto-style1 {
            width: 422px;
        }
        .auto-style2 {
            width: 21px;
        }
        .auto-style3 {
            margin-left: 40px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <table style="width:100%;">
                <tr>
                    <td colspan="3"><h4>Schedule Management</h4></td>
                </tr>
                <tr>
                    <td colspan="3">Add course schedule</td>
                </tr>
                <tr>
                    <td class="auto-style1">1. Select a Course</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:DropDownList ID="ddlSelectCourse" runat="server" DataSourceID="sdsCourseList" DataTextField="courseTitle" DataValueField="courseID">
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator3" runat="server" ControlToValidate="ddlSelectCourse" ErrorMessage="Please select a course" ForeColor="Red" SetFocusOnError="True">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">2. Select a date</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:Calendar ID="cldDate" runat="server"></asp:Calendar>
                        <asp:Label ID="lblSelectDate" runat="server"></asp:Label>
                        <br />
                        <asp:Label ID="lblCalendarMsg" runat="server" ForeColor="Red" Text="The selected date cannot larger than today"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">3. Enter the time period</td>
                    <td class="auto-style2">:</td>
                    <td>From -
                        <asp:DropDownList ID="ddlFromHour" runat="server">
                            <asp:ListItem Selected="True" Value="-">Select Hour</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>6</asp:ListItem>
                            <asp:ListItem>7</asp:ListItem>
                            <asp:ListItem>8</asp:ListItem>
                            <asp:ListItem>9</asp:ListItem>
                            <asp:ListItem>10</asp:ListItem>
                            <asp:ListItem>11</asp:ListItem>
                            <asp:ListItem>12</asp:ListItem>
                        </asp:DropDownList>
&nbsp;:
                        00
&nbsp;<asp:DropDownList ID="ddlFromAMPM" runat="server">
                            <asp:ListItem Selected="True" Value="-">Select AM/PM</asp:ListItem>
                            <asp:ListItem>AM</asp:ListItem>
                            <asp:ListItem>PM</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>To&nbsp;&nbsp;&nbsp;&nbsp; -
                        <asp:DropDownList ID="ddlToHour" runat="server">
                            <asp:ListItem Selected="True" Value="-">Select Hour</asp:ListItem>
                            <asp:ListItem>1</asp:ListItem>
                            <asp:ListItem>2</asp:ListItem>
                            <asp:ListItem>3</asp:ListItem>
                            <asp:ListItem>4</asp:ListItem>
                            <asp:ListItem>5</asp:ListItem>
                            <asp:ListItem>6</asp:ListItem>
                            <asp:ListItem>7</asp:ListItem>
                            <asp:ListItem>8</asp:ListItem>
                            <asp:ListItem>9</asp:ListItem>
                            <asp:ListItem>10</asp:ListItem>
                            <asp:ListItem>11</asp:ListItem>
                            <asp:ListItem>12</asp:ListItem>
                        </asp:DropDownList>
&nbsp;:
                        00
&nbsp;<asp:DropDownList ID="ddlToAMPM" runat="server">
                            <asp:ListItem Selected="True" Value="-">Select AM/PM</asp:ListItem>
                            <asp:ListItem>AM</asp:ListItem>
                            <asp:ListItem>PM</asp:ListItem>
                        </asp:DropDownList>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td>
                        <asp:Label ID="lblTimePeriodSelected" runat="server"></asp:Label>
                        <br />
                        <asp:Label ID="lblTimePeriodErrMsg" runat="server" ForeColor="Red"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">4. Course teacher</td>
                    <td class="auto-style2">:</td>
                    <td class="auto-style3">
                        <asp:TextBox ID="txtTeacher" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator1" runat="server" ControlToValidate="txtTeacher" ErrorMessage="Please enter a name" ForeColor="Red" SetFocusOnError="True">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">5. Maximum number of customer allowed</td>
                    <td class="auto-style2">:</td>
                    <td class="auto-style3">
                        <asp:TextBox ID="txtMaxCust" runat="server"></asp:TextBox>
                        <asp:RequiredFieldValidator ID="RequiredFieldValidator2" runat="server" ControlToValidate="txtMaxCust" ErrorMessage="Please enter a number" ForeColor="Red" SetFocusOnError="True">*</asp:RequiredFieldValidator>
                        <asp:RangeValidator ID="RangeValidator1" runat="server" ControlToValidate="txtMaxCust" ErrorMessage="The number must in range of 10 - 30" ForeColor="Red" MaximumValue="30" MinimumValue="10" SetFocusOnError="True">*</asp:RangeValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" />
&nbsp;&nbsp;
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td class="auto-style2">&nbsp;</td>
                    <td class="auto-style3">
                        <asp:Label ID="lblAddScheduleMsg" runat="server"></asp:Label>
                    </td>
                </tr>
            </table>
        </div>
        <asp:SqlDataSource ID="sdsCourseList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [courseID], [courseTitle] FROM [Course]"></asp:SqlDataSource>
        <br />
        <table style="width:100%;">
            <tr>
                <td colspan="3">Edit / Delete Schedule</td>
            </tr>
            <tr>
                <td colspan="3">Select the schedule you want to edit / delete</td>
            </tr>
            <tr>
                <td colspan="3">&nbsp;</td>
            </tr>
            <tr>
                <td colspan="3">
                    <asp:GridView ID="gvScheduleList" runat="server" AutoGenerateColumns="False" DataKeyNames="scheduleID" DataSourceID="sdsScheduleList">
                        <Columns>
                            <asp:CommandField ShowDeleteButton="True" ShowSelectButton="True" />
                            <asp:BoundField DataField="scheduleID" HeaderText="scheduleID" ReadOnly="True" SortExpression="scheduleID" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="sdsScheduleList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" DeleteCommand="DELETE FROM [Schedule] WHERE [scheduleID] = @scheduleID" InsertCommand="INSERT INTO [Schedule] ([scheduleID]) VALUES (@scheduleID)" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [scheduleID] FROM [Schedule]">
                        <DeleteParameters>
                            <asp:Parameter Name="scheduleID" Type="String" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="scheduleID" Type="String" />
                        </InsertParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td colspan="3">&nbsp;</td>
            </tr>
            <tr>
                <td colspan="3">
                    <asp:DetailsView ID="dvScheduleList" runat="server" AutoGenerateRows="False" DataKeyNames="scheduleID" DataSourceID="sdsScheduleDetail" Height="50px" Width="125px">
                        <Fields>
                            <asp:BoundField DataField="scheduleID" HeaderText="scheduleID" ReadOnly="True" SortExpression="scheduleID" />
                            <asp:BoundField DataField="courseID" HeaderText="courseID" SortExpression="courseID" />
                            <asp:BoundField DataField="courseTitle" HeaderText="courseTitle" SortExpression="courseTitle" />
                            <asp:BoundField DataField="courseDate" HeaderText="courseDate" SortExpression="courseDate" />
                            <asp:BoundField DataField="courseTime" HeaderText="courseTime" SortExpression="courseTime" />
                            <asp:BoundField DataField="courseTeacher" HeaderText="courseTeacher" SortExpression="courseTeacher" />
                            <asp:BoundField DataField="noSeatLeft" HeaderText="noSeatLeft" SortExpression="noSeatLeft" />
                        </Fields>
                    </asp:DetailsView>
                    <asp:SqlDataSource ID="sdsScheduleDetail" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Schedule.scheduleID, Schedule.courseID, Course.courseTitle, Schedule.courseDate, Schedule.courseTime, Schedule.courseTeacher, Schedule.noSeatLeft FROM Schedule INNER JOIN Course ON Schedule.courseID = Course.courseID WHERE (Schedule.scheduleID = @ScheduleID)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="gvScheduleList" Name="ScheduleID" PropertyName="SelectedValue" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <br />
    </form>
</body>
</html>
