<%@ Page Language="C#" MasterPageFile="~/Admin&Staff.Master" AutoEventWireup="true" CodeBehind="ScheduleManagement.aspx.cs" Inherits="Savor___Skill.Staff.ScheduleManagement" %>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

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

        .Schedule{
            font-family: sans-serif;
    
        }

           .title-text{
            padding-top:30px;
            text-align: center;
            padding-bottom:100px;

        }

        .title-text p{
            margin:auto;
            font-size: 20px;
            color:#ffffff;
            font-weight: bold;
            position: relative;
            z-index:1;
            display: inline-block;
            padding-left: 10px;
        }

        .title-text p::after {
            content: '';
            width: 137px;
            height: 75px;
            background: linear-gradient(#FDEA9F,#FF7396);
            position: absolute;
            top: -30px;
            left: 0;
            z-index: -1;
            transform: rotate(10deg);
            border-top-left-radius: 87.5px;
            border-bottom-right-radius: 87.5px;
        }
           .title-text2{
            padding-top:30px;
            text-align: center;
            padding-bottom:100px;

        }

            .title-text2 p{
            margin:auto;
            font-size: 17px;
            color:#ffffff;
            font-weight: bold;
            position: relative;
            z-index:1;
            display: inline-block;
            padding-left: 10px;
        }

        .title-text2 p::after {
            content: '';
            width: 137px;
            height: 75px;
            background: linear-gradient(#FDEA9F,#FF7396);
            position: absolute;
            top: -30px;
            left: 0;
            z-index: -1;
            transform: rotate(10deg);
            border-top-left-radius: 87.5px;
            border-bottom-right-radius: 87.5px;
        }

    </style>

        <div class="Schedule">
            <div class="Title"> 
                <h2>Schedule Management</h2>
                <br />
                <hr> 
            </div>
            <table style="width:100%;">

                <tr>
                    <td colspan="3" class="title-text2"><p>Add Schedule</p></td>
                    
                </tr>
                <tr>
                    <td class="auto-style1">1. Select a Course</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:DropDownList ID="ddlSelectCourse" runat="server" DataSourceID="sdsCourseList" DataTextField="courseTitle" DataValueField="courseID">
                        </asp:DropDownList>
                        <asp:RequiredFieldValidator ID="rfvSelectCourse" runat="server" ControlToValidate="ddlSelectCourse" ErrorMessage="Please select a course" ForeColor="Red" SetFocusOnError="True">*</asp:RequiredFieldValidator>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">2. Select a date</td>
                    <td class="auto-style2">:</td>
                    <td>
                        <asp:Calendar ID="cldDate" runat="server" BackColor="#FF99CC" BorderColor="#FF0066"></asp:Calendar>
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
                        <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" CssClass="explore-button" />
&nbsp;&nbsp;
                        <asp:Button ID="btnCancel" runat="server" Text="Cancel" CssClass="explore-button" />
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
        
        <asp:SqlDataSource ID="sdsCourseList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT courseID, courseTitle FROM Course WHERE (status = 'Available')"></asp:SqlDataSource>
        <br />
        <table style="width:100%;">
            <tr>
                <td colspan="3" class="title-text"><p>Edit / Delete</p></td>
                
            </tr>
            <tr>
                <td colspan="3 ">Select the schedule you want to close</td>
            </tr>
            <tr>
                <td colspan="3">&nbsp;</td>
            </tr>
            <tr>
                <td colspan="3">
                    <asp:GridView ID="gvScheduleList" runat="server" AutoGenerateColumns="False" DataKeyNames="scheduleID" DataSourceID="sdsScheduleList" Width="369px" AllowPaging="True">
                        <Columns>
                            <asp:CommandField ShowSelectButton="True" />
                            <asp:BoundField DataField="scheduleID" HeaderText="scheduleID" ReadOnly="True" SortExpression="scheduleID" />
                            <asp:BoundField DataField="courseDate" HeaderText="courseDate" SortExpression="courseDate" />
                            <asp:BoundField DataField="courseTime" HeaderText="courseTime" SortExpression="courseTime" />
                        </Columns>
                    </asp:GridView>
                    <asp:SqlDataSource ID="sdsScheduleList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" DeleteCommand="DELETE FROM [Schedule] WHERE [scheduleID] = @scheduleID" InsertCommand="INSERT INTO [Schedule] ([scheduleID], [courseDate], [courseTime]) VALUES (@scheduleID, @courseDate, @courseTime)" ProviderName="System.Data.SqlClient" SelectCommand="SELECT [scheduleID], [courseDate], [courseTime] FROM [Schedule]" UpdateCommand="UPDATE [Schedule] SET [courseDate] = @courseDate, [courseTime] = @courseTime WHERE [scheduleID] = @scheduleID">
                        <DeleteParameters>
                            <asp:Parameter Name="scheduleID" Type="String" />
                        </DeleteParameters>
                        <InsertParameters>
                            <asp:Parameter Name="scheduleID" Type="String" />
                            <asp:Parameter DbType="Date" Name="courseDate" />
                            <asp:Parameter Name="courseTime" Type="String" />
                        </InsertParameters>
                        <UpdateParameters>
                            <asp:Parameter DbType="Date" Name="courseDate" />
                            <asp:Parameter Name="courseTime" Type="String" />
                            <asp:Parameter Name="scheduleID" Type="String" />
                        </UpdateParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td colspan="3">&nbsp;</td>
            </tr>
            <tr>
                <td colspan="3">
                    <asp:DetailsView ID="dvScheduleList" runat="server" AutoGenerateRows="False" DataKeyNames="scheduleID" DataSourceID="sdsScheduleDetail" Height="50px" Width="100%" BorderColor="#FF0066">
                        <Fields>
                            <asp:BoundField DataField="scheduleID" HeaderText="scheduleID" ReadOnly="True" SortExpression="scheduleID" />
                            <asp:BoundField DataField="courseID" HeaderText="courseID" SortExpression="courseID" />
                            <asp:BoundField DataField="courseTitle" HeaderText="courseTitle" SortExpression="courseTitle" />
                            <asp:BoundField DataField="courseDate" HeaderText="courseDate" SortExpression="courseDate" />
                            <asp:BoundField DataField="courseTime" HeaderText="courseTime" SortExpression="courseTime" />
                            <asp:BoundField DataField="courseTeacher" HeaderText="courseTeacher" SortExpression="courseTeacher" />
                            <asp:BoundField DataField="noSeatLeft" HeaderText="noSeatLeft" SortExpression="noSeatLeft" />
                            <asp:BoundField DataField="status" HeaderText="status" SortExpression="status" />
                        </Fields>
                    </asp:DetailsView>
                    <asp:SqlDataSource ID="sdsScheduleDetail" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Schedule.scheduleID, Schedule.courseID, Course.courseTitle, Schedule.courseDate, Schedule.courseTime, Schedule.courseTeacher, Schedule.noSeatLeft, Schedule.status FROM Schedule INNER JOIN Course ON Schedule.courseID = Course.courseID WHERE (Schedule.scheduleID = @ScheduleID)">
                        <SelectParameters>
                            <asp:ControlParameter ControlID="gvScheduleList" Name="ScheduleID" PropertyName="SelectedValue" />
                        </SelectParameters>
                    </asp:SqlDataSource>
                </td>
            </tr>
            <tr>
                <td>
                    <br />
                    Click this button to change the status of the selected schedule (Available -&gt; Not Available, or vice versa)<br />
                    <asp:Button ID="btnChangeStatus" runat="server" CssClass="explore-button" Text="Change Status" CausesValidation="False" OnClick="btnChangeStatus_Click" />
                    <br />
                    <br />
                    <asp:Label ID="lblChangeStatus" runat="server" ForeColor="Red"></asp:Label>
                </td>
                <td>&nbsp;</td>
                <td>&nbsp;</td>
            </tr>
        </table>
        <br />
            </div>
</asp:Content>