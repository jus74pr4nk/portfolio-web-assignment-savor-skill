<%@ Page Language="C#" MasterPageFile="~/Admin&Staff.Master" AutoEventWireup="true" CodeBehind="RoleManagement.aspx.cs" Inherits="Savor___Skill.Admin.RoleManagement" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style type="text/css">
        .auto-style1 {
            width: 296px;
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

        .auto-style2 {
            width: 296px;
            height: 38px;
        }
        .auto-style3 {
            height: 38px;
        }
        .auto-style4 {
            width: 100%;
        }

        .Role{
            font-family: sans-serif;
        }
    </style>

        <div class="Role">
            <div class="Title"> 
                <h2>Membership and Role Management</h2>
                <br />
                 <hr> 
                </div>
            
            <table class="auto-style4">

                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style2">Users:</td>
                    <td colspan="2" class="auto-style3">
                        <asp:DropDownList ID="ddlUsers" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlUsers_SelectedIndexChanged">
                        </asp:DropDownList>
&nbsp;&nbsp;
                        <asp:Button ID="btnGetUsers" runat="server" OnClick="btnGetUsers_Click" Text="Get Users" CssClass="explore-button" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">Create Role:</td>
                    <td colspan="2">
                        <asp:TextBox ID="txtRole" runat="server"></asp:TextBox>
&nbsp;<asp:Button ID="btnCreateRole" runat="server" OnClick="btnCreateRole_Click" Text="Create Role" CssClass="explore-button" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">Roles:</td>
                    <td colspan="2">
                        <asp:DropDownList ID="ddlRoles" runat="server" AutoPostBack="True" OnSelectedIndexChanged="ddlRoles_SelectedIndexChanged">
                        </asp:DropDownList>
&nbsp;&nbsp;
                        <asp:Button ID="btnGetRoles" runat="server" OnClick="btnGetRoles_Click" Text="Get Roles" CssClass="explore-button" />
&nbsp;
                        <asp:Button ID="btnGetUsersinRole" runat="server" OnClick="btnGetUsersinRole_Click" Text="Get User in Role" CssClass="explore-button" />
                        <br />
                        <br />
                        <asp:ListBox ID="lstUsers" runat="server"></asp:ListBox>
                        <br />
                        <br />
                        <br />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">Assign Role to user</td>
                    <td colspan="2">
                        <asp:TextBox ID="txtUserName" runat="server"></asp:TextBox>
&nbsp;<asp:TextBox ID="txtRoleName" runat="server"></asp:TextBox>
&nbsp;&nbsp;
                        <asp:Button ID="btnAssign" runat="server" OnClick="btnAssign_Click" Text="Assign" CssClass="explore-button" />
                    </td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td colspan="2">&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style1">&nbsp;</td>
                    <td colspan="2">&nbsp;</td>
                </tr>
            </table>
        </div>
</asp:Content>