<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="EditProfile.aspx.cs" Inherits="Savor___Skill.MyProfile.EditProfile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .auto-style6 {
            width: 459px;
        }
        .auto-style7 {
            width: 33px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <table style="width:100%;">
        <tr>
            <td colspan="3"><h4>Edit Profile Information</h4></td>
        </tr>
        <tr>
            <td colspan="3">You can edit your profile information here</td>
        </tr>
        <tr>
            <td class="auto-style6">Name</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:TextBox ID="TextBox1" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ErrorMessage="Please enter a name">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Date of Birth</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Calendar ID="Calendar1" runat="server"></asp:Calendar>
                <br />
                Selected Date:
                <asp:Label ID="lblSelectDOB" runat="server"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblDOBErrMsg" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Address</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:TextBox ID="TextBox2" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ErrorMessage="Please enter an address">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Contact</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:TextBox ID="TextBox3" runat="server"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvContact" runat="server" ErrorMessage="Please enter a contact number">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" />
            </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" />
            </td>
        </tr>
    </table>

</asp:Content>
