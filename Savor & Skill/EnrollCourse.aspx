<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="EnrollCourse.aspx.cs" Inherits="Savor___Skill.EnrollCourse" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style6 {
            width: 503px;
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
        <tr>
            <td>Start with day first:</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>Day</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:CheckBoxList ID="cblDay" runat="server">
                    <asp:ListItem>Monday</asp:ListItem>
                    <asp:ListItem>Tuesday</asp:ListItem>
                    <asp:ListItem>Wednesday</asp:ListItem>
                    <asp:ListItem>Thursday</asp:ListItem>
                    <asp:ListItem>Friday</asp:ListItem>
                </asp:CheckBoxList>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>
    <br />
    <br />
    Course:<br />
    <table style="width:100%;">
        <tr>
            <td class="auto-style6">
                <asp:Label ID="lblMonday" runat="server" Text="Monday"></asp:Label>
            </td>
            <td>
                <asp:CheckBoxList ID="cblMondayCourse" runat="server">
                </asp:CheckBoxList>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">
                <asp:Label ID="lblTuesday" runat="server" Text="Tuesday"></asp:Label>
            </td>
            <td>
                <asp:CheckBoxList ID="cblTuesdayCourse" runat="server">
                </asp:CheckBoxList>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">
                <asp:Label ID="lblWednesday" runat="server" Text="Wednesday"></asp:Label>
            </td>
            <td>
                <asp:CheckBoxList ID="cblWednesdayCourse" runat="server">
                </asp:CheckBoxList>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">
                <asp:Label ID="lblThursday" runat="server" Text="Thursday"></asp:Label>
            </td>
            <td>
                <asp:CheckBoxList ID="cblThursdayCourse" runat="server">
                </asp:CheckBoxList>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">
                <asp:Label ID="lblFriday" runat="server" Text="Friday"></asp:Label>
            </td>
            <td>
                <asp:CheckBoxList ID="cblFridayCourse" runat="server">
                </asp:CheckBoxList>
            </td>
        </tr>
    </table>
    <br />
    <asp:Button ID="btnEnroll" runat="server" Text="Enroll" />
&nbsp;&nbsp;&nbsp;&nbsp;
    <asp:Button ID="btnCancel" runat="server" Text="Cancel" />
</asp:Content>
