<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="Savor___Skill.Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style type="text/css">
    .auto-style6 {
        width: 348px;
    }
    .auto-style7 {
        width: 61px;
    }
</style>




    <table style="width:100%;">
        <tr>
            <td colspan="3"><h4>Profile Information</h4>
            </td>
        </tr>
        <tr>
            <td colspan="3">Here is your profile information</td>
        </tr>
        <tr>
            <td class="auto-style6">Name</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblName" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Date of Birth</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblDOB" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Date Join</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblDateJoin" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">No. of Lesson Registered</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblNoLessonReg" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Address</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblAddress" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Contact</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Label ID="lblContact" runat="server"></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>
                <asp:Button ID="btnEditProfile" runat="server" Text="Edit Profile" OnClick="btnEditProfile_Click" PostBackUrl="~/MyProfile/EditProfile.aspx" />
                <br />
                <asp:HyperLink ID="HyperLink1" runat="server" NavigateUrl="~/EnrollCourse.aspx">HyperLink</asp:HyperLink>
                <br />
                <asp:LoginStatus ID="LoginStatus1" runat="server" />
            </td>
        </tr>
    </table>



</asp:Content>
