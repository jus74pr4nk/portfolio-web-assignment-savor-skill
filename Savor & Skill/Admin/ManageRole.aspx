<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ManageRole.aspx.cs" Inherits="Savor___Skill.Admin.ManageRole" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            ----------------<br />
            Create Role<br />
            ----------------<br />
            Role
            <asp:TextBox ID="txtRole" runat="server"></asp:TextBox>
&nbsp;<asp:Button ID="btnCreateRole" runat="server" OnClick="btnCreateRole_Click" Text="Create Role" />
            <br />
            <asp:Label ID="lblCreateRoleErrMsg" runat="server"></asp:Label>
            <br />
            ----------------<br />
            Assign Role<br />
            ----------------<br />
            Role List:<br />
            <asp:ListBox ID="lstRole" runat="server" AutoPostBack="True" OnSelectedIndexChanged="lstRole_SelectedIndexChanged"></asp:ListBox>
            <br />
            <br />
            User List:<br />
            <asp:ListBox ID="lstUsers" runat="server" AutoPostBack="True" OnSelectedIndexChanged="lstUsers_SelectedIndexChanged"></asp:ListBox>
            <br />
            <asp:Button ID="btnAssignRole" runat="server" OnClick="btnAssignRole_Click" Text="Assign Role" />
            <br />
            <asp:Label ID="lblAssignRoleErrMsg" runat="server"></asp:Label>
            <br />
            <br />
            Role-User List:<br />
            <asp:ListBox ID="lstRoleUsers" runat="server"></asp:ListBox>
            <br />
            <asp:Button ID="btnGetUser" runat="server" Text="Get User" OnClick="btnGetUser_Click1" />
            <br />
            <asp:Label ID="lblGetUserInRoleErrMsg" runat="server"></asp:Label>
            <br />
            ------------------------------<br />
            Remove roles from users<br />
            ------------------------------<br />
            <br />
            From the role list:<br />
            <asp:Label ID="lblRoleChosen" runat="server"></asp:Label>
            <br />
            <br />
            The user you want to remove:<br />
            <asp:Label ID="lblRemoveUser" runat="server"></asp:Label>
            <br />
            <br />
            <asp:Label ID="lblRemoveUserErrMsg" runat="server"></asp:Label>
            <br />
            <br />
            <asp:Button ID="btnRemoveRole" runat="server" OnClick="btnRemoveRole_Click" Text="Remove Role" />
        </div>
    </form>
</body>
</html>
