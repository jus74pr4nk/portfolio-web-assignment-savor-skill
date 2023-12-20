<%@ Page Title="" Language="C#" MasterPageFile="~/Admin&Staff.Master" AutoEventWireup="true" CodeBehind="ViewParticipants.aspx.cs" Inherits="Savor___Skill.Staff.ViewParticipants" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">


    <table style="width:100%;">
        <tr>
            <td colspan="3">View Participants</td>
        </tr>
        <tr>
            <td colspan="3">Select the schedule you wishes to view the participants</td>
        </tr>
        <tr>
            <td colspan="3">Schedule List:</td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:GridView ID="gvScheduleList" runat="server" AutoGenerateColumns="False" DataKeyNames="scheduleID" DataSourceID="sdsScheduleList" AllowPaging="True" AllowSorting="True">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="scheduleID" HeaderText="scheduleID" ReadOnly="True" SortExpression="scheduleID" />
                        <asp:BoundField DataField="courseID" HeaderText="courseID" SortExpression="courseID" />
                        <asp:BoundField DataField="courseTitle" HeaderText="courseTitle" SortExpression="courseTitle" />
                        <asp:BoundField DataField="courseDate" HeaderText="courseDate" SortExpression="courseDate" />
                        <asp:BoundField DataField="courseTime" HeaderText="courseTime" SortExpression="courseTime" />
                        <asp:BoundField DataField="noSeatLeft" HeaderText="noSeatLeft" SortExpression="noSeatLeft" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="sdsScheduleList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Schedule.scheduleID, Schedule.courseID, Course.courseTitle, Schedule.courseDate, Schedule.courseTime, Schedule.noSeatLeft FROM Schedule INNER JOIN Course ON Schedule.courseID = Course.courseID"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td colspan="3">&nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">
                
                <asp:Repeater ID="Repeater1" runat="server" DataSourceID="sdsParticipantsList">
                    <HeaderTemplate>      
                        <table style="border:1px solid #0000FF; width:500px" cellpadding="0">  
                            <tr style="background-color:#FF6600; color:#000000; font-size: large; font-weight: bold;">  
                                <td colspan="2">  
                                    <b>Participants</b>
                                </td>  
                            </tr>  
                    </HeaderTemplate>  
                    <ItemTemplate>  
                        <tr style="background-color:#EBEFF0">  
                            <td>  
                                <table style="background-color:#EBEFF0;border-top:1px dotted #df5015; width:500px" >  
                                <tr>  
                                    <td>
                                        Customer ID:  <asp:Label ID="lblName" runat="server" Text='<%#Eval("custID") %>' Font-Bold="true"/>  
                                    </td>  
                                </tr>  
                            </table>  
                            </td>  
                        </tr>  
                        <tr>  
                            <td>
                                Customer Name: <asp:Label ID="lblComment" runat="server" Text='<%#Eval("custName") %>'/>  
                            </td>  
                        </tr>  
                        <tr>  
                            <td>  
                                <table style="background-color:#EBEFF0;border-top:1px dotted #df5015;border-bottom:1px solid #df5015; width:500px" >  
                                <tr>  
                                    <td>Register Date: <asp:Label ID="lblUser" runat="server" Font-Bold="true" Text='<%#Eval("regDate") %>'/></td>  
                                </tr>
                                <tr>
                                    <td>Register Time:<asp:Label ID="lblDate" runat="server" Font-Bold="true" Text='<%#Eval("regTime") %>'/></td>
                                </tr>
                                </table>  
                            </td>  
                        </tr>  
                        <tr>  
                            <td colspan="2"> </td>  
                        </tr>  
                    </ItemTemplate>  
                    <FooterTemplate>  
                    </table>  
                    </FooterTemplate>
                </asp:Repeater>
                <br />
                <asp:SqlDataSource ID="sdsParticipantsList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Registration.custID, Profile.custName, Registration.regDate, Registration.regTime FROM Profile INNER JOIN Registration ON Profile.custID = Registration.custID INNER JOIN Schedule ON Registration.scheduleID = Schedule.scheduleID WHERE (Schedule.scheduleID = @scheduleID)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="gvScheduleList" Name="scheduleID" PropertyName="SelectedValue" />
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


</asp:Content>
