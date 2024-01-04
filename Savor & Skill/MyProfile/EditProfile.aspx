<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="EditProfile.aspx.cs" Inherits="Savor___Skill.MyProfile.EditProfile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .auto-style6 {
        width: 459px;
    }
    .auto-style7 {
        width: 33px;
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
                <asp:TextBox ID="txtName" runat="server" AutoPostBack="True" OnTextChanged="txtName_TextChanged"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvName" runat="server" ErrorMessage="Please enter a name" ControlToValidate="txtName" ForeColor="Red">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Date of Birth</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:Calendar ID="cldDOB" runat="server" OnSelectionChanged="cldDOB_SelectionChanged">
                    <TitleStyle BackColor="#FF4081" BorderColor="#FFFBE5" />
                </asp:Calendar>
                <br />
                Selected Date:
                <asp:Label ID="lblSelectDOB" runat="server"></asp:Label>
                <br />
                <br />
                <asp:Label ID="lblDOBErrMsg" runat="server" ForeColor="Red">* Birth date should not greater than today&#39;s date</asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Address</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:TextBox ID="txtAddress" runat="server" AutoPostBack="True" OnTextChanged="txtAddress_TextChanged" TextMode="MultiLine"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvAddress" runat="server" ErrorMessage="Please enter an address" ControlToValidate="txtAddress" ForeColor="Red">*</asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">Contact</td>
            <td class="auto-style7">:</td>
            <td>
                <asp:TextBox ID="txtContact" runat="server" AutoPostBack="True" OnTextChanged="txtContact_TextChanged"></asp:TextBox>
                <asp:RequiredFieldValidator ID="rfvContact" runat="server" ErrorMessage="Please enter a contact number" ControlToValidate="txtContact" ForeColor="Red">*</asp:RequiredFieldValidator>
                <asp:RegularExpressionValidator ID="revContact" runat="server" ControlToValidate="txtContact" ErrorMessage="Please enter a valid contact number" ForeColor="Red" ValidationExpression="\d{10,11}">*</asp:RegularExpressionValidator>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>
                <asp:ValidationSummary ID="ValidationSummary1" runat="server" ForeColor="Red" />
            </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>
                <asp:Button ID="btnSubmit" runat="server" Text="Submit" OnClick="btnSubmit_Click" CssClass="explore-button" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnCancel" runat="server" Text="Cancel" OnClick="btnCancel_Click" CssClass="explore-button" />
            </td>
        </tr>
    </table>

</asp:Content>
