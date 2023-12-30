<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="ProfileInfo.aspx.cs" Inherits="Savor___Skill.CreateAccount.ProfileInfo" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
                <style>
        .registerBox{
            padding-top:30px;
            padding-bottom:30px;
            text-align:center;       
            width:600px;
            margin-left:auto;
            margin-right:auto;
        }
    </style>
    <div class="registerBox">
        <div _designerregion="0">
            <table id="userInfoTable" style="color:Red;background-color:#FEB3DC;font-size:100%;width:600px;">
                <tr>
    <td align="center" colspan="2" style="color:#663300;background-color:#FFFBE5;border-color:#F1BDD8;border-style:Solid;font-family:Arial Black;font-weight:bold;font-style:normal;">Before creating an account, let us know about you!</td>
</tr>
                <tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="NameLabel" runat="server">Name*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtName" runat="server" BackColor="#FFE4ED" OnTextChanged="txtName_TextChanged"></asp:TextBox>
        <asp:RequiredFieldValidator ID="NameRequired" runat="server" ErrorMessage="You must enter a name" ControlToValidate="txtName" ForeColor="Red">*</asp:RequiredFieldValidator>
    </td>
</tr>
<tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="DOBLabel" runat="server">Birth Date*:</asp:Label>
    </td>
    <td>
        <asp:Calendar ID="cldDOB" runat="server" OnSelectionChanged="cldDOB_SelectionChanged"></asp:Calendar>
        <br />
        <asp:Label ID="lblDOB" runat="server"></asp:Label>
    </td>
</tr>
<tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="AddressLabel" runat="server">Address*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtAddress" runat="server" BackColor="#FFE4ED" AutoPostBack="True" OnTextChanged="txtAddress_TextChanged" TextMode="MultiLine"></asp:TextBox>
        <asp:RequiredFieldValidator ID="AddressRequired" runat="server" ErrorMessage="You must enter your home address" ControlToValidate="txtAddress" ForeColor="Red">*</asp:RequiredFieldValidator>
    </td>
</tr>
<tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="ContactLabel" runat="server">Contact Number (0123456789)*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtContact" runat="server" BackColor="#FFE4ED" AutoPostBack="True" OnTextChanged="txtContact_TextChanged"></asp:TextBox>
        <asp:RequiredFieldValidator ID="ContactRequired" runat="server" ErrorMessage="You must enter your contact number, enter only number" ControlToValidate="txtContact" ForeColor="Red">*</asp:RequiredFieldValidator>
    </td>
</tr>
<tr>
    <td align="left" style="color:Red;" colspan="2">
        <asp:Label ID="lblNameErrMsg" runat="server" Text="-&gt; Please enter a name."></asp:Label>
        <br />
        <asp:Label ID="lblDOBErrMsg" runat="server" Text="-&gt; Please select a valid date. The date must not greater than today's date."></asp:Label>
        <br />
        <asp:Label ID="lblAddressErrMsg" runat="server" Text="-&gt; Please enter a address."></asp:Label>
        <br />
        <asp:Label ID="lblContactErrMsg" runat="server" Text="-&gt; Please enter a valid contact number."></asp:Label>
    </td>
</tr>
            </table>
            <br />
            <asp:Button ID="btnNext" runat="server" Text="Next" PostBackUrl="~/CreateAccount/CreateAccount.aspx" OnClick="btnNext_Click" />
        </div>
    </div>
</asp:Content>
