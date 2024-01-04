<%@ Page Language="C#" MasterPageFile="~/Admin&Staff.Master" AutoEventWireup="true" CodeBehind="ManageRole.aspx.cs" Inherits="Savor___Skill.Admin.ManageRole" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .Role{
            font-family: sans-serif;
            padding-top:50px;
        }

        .Role table{
            text-align:center.
        }
        #CAT {
            width: 100%;
            padding: 70px 0;
            background: #CCCCFF;
        }
        
        hr{
            background: #345C75;
            height: 3px;
            border:0;
            margin:15px auto;
            width: 60%;
        }


        .title-text{
            text-align: center;
            padding-bottom:70px;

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
        .auto-style1 {
            width: 225px;
        }
        .auto-style2 {
            width: 39px;
        }
        .auto-style3 {
            width: 225px;
            height: 86px;
        }
        .auto-style4 {
            width: 39px;
            height: 86px;
        }
        .auto-style5 {
            height: 86px;
        }
        .auto-style6 {
            height: 29px;
        }


        .Title{
            display: flex;
            flex-direction: column;
            justify-content: center;
            align-items: center;
            color: #345C75;
            font-family: sans-serif;
           

        }

        .Title h2{
            font-size:35px;
        }
        .auto-style7 {
            width: 275px;
        }
        .auto-style8 {
            width: 100%;
        }
        .auto-style9 {
            width: 275px;
            height: 173px;
        }
        .auto-style10 {
            height: 173px;
        }
        .auto-style11 {
            width: 275px;
            height: 231px;
        }
        .auto-style12 {
            height: 231px;
        }
    </style>
        <div class="Role">

            <div class="title-text">
             <p>Create Role</p>
            </div>

            <table class="auto-style8">
                <tr>
                    <td class="auto-style6">Role</td>
                    <td class="auto-style6">:</td>
                    <td class="auto-style6"><asp:TextBox ID="txtRole" runat="server"></asp:TextBox></td>
                    
                </tr>
                <tr>
                    <td class="auto-style6">&nbsp;</td>
                    <td class="auto-style6">&nbsp;</td>
                    <td class="auto-style6"><asp:Button ID="btnCreateRole" runat="server" OnClick="btnCreateRole_Click" Text="Create Role" CssClass="explore-button" /></td>
                    
                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>
            <asp:Label ID="lblCreateRoleErrMsg" runat="server" ForeColor="#345C75" ></asp:Label>
                    </td>

                </tr>
                <tr>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>

                </tr>
            </table>
            <section id="CAT">

                <div class="title-text">
                 <p>Assign Role</p>
                    
                </div>
                <table style="width: 100%;">
                    <tr>
                        <td class="auto-style3">Role List</td>
                        <td class="auto-style4">:</td>
                        <td class="auto-style5">
                            <asp:ListBox ID="lstRole" runat="server" AutoPostBack="True" OnSelectedIndexChanged="lstRole_SelectedIndexChanged" Height="113px" Width="126px"></asp:ListBox>
                            <br />
                        </td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">&nbsp;</td>
                        <td class="auto-style2">&nbsp;</td>
                        <td>
                            &nbsp;</td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">User List</td>
                        <td class="auto-style2">:</td>
                        <td>
            <asp:ListBox ID="lstUsers" runat="server" AutoPostBack="True" OnSelectedIndexChanged="lstUsers_SelectedIndexChanged" Height="113px" Width="126px"></asp:ListBox>
                            <br />
                        </td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">&nbsp;</td>
                        <td class="auto-style2">&nbsp;</td>
                        <td>
            <asp:Button ID="btnAssignRole" runat="server" OnClick="btnAssignRole_Click" Text="Assign Role" CssClass="explore-button" />
                        </td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">&nbsp;</td>
                        <td class="auto-style2">&nbsp;</td>
                        <td>
            <asp:Label ID="lblAssignRoleErrMsg" runat="server" ForeColor="#345C75"></asp:Label>
                        </td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">&nbsp;</td>
                        <td class="auto-style2">&nbsp;</td>
                        <td>
                            &nbsp;</td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">Role-User List</td>
                        <td class="auto-style2">:</td>
                        <td>
            <asp:ListBox ID="lstRoleUsers" runat="server"  Height="113px" Width="126px"></asp:ListBox>
                            <br />
                        </td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">&nbsp;</td>
                        <td class="auto-style2">&nbsp;</td>
                        <td>
            <asp:Button ID="btnGetUser" runat="server" Text="Get User" OnClick="btnGetUser_Click1" CssClass="explore-button" />
                        </td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">&nbsp;</td>
                        <td class="auto-style2">&nbsp;</td>
                        <td>
            <asp:Label ID="lblGetUserInRoleErrMsg" runat="server" ForeColor="#345C75"></asp:Label>
                        </td>
                        
                    </tr>
                    <tr>
                        <td class="auto-style1">&nbsp;</td>
                        <td class="auto-style2">&nbsp;</td>
                        <td>
                            &nbsp;</td>
                        
                    </tr>
                </table>
                </section>
 
                <div class="Title"> 
                    <h2>Remove roles from users</h2>

                    <hr> 
            </div>


            <table style="width:100%;">
                <tr>
                    <td class="auto-style9">From the role list</td>
                    <td class="auto-style10">:</td>
                    <td class="auto-style10">
            <asp:Label ID="lblRoleChosen" runat="server" ForeColor="#345C75"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style11">The user you want to remove</td>
                    <td class="auto-style12">:</td>
                    <td class="auto-style12">
            <asp:Label ID="lblRemoveUser" runat="server" ForeColor="#345C75"></asp:Label>
                    </td>
                </tr>
                <tr>
                    <td class="auto-style7">&nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        &nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
            <asp:Label ID="lblRemoveUserErrMsg" runat="server" ForeColor="Red"></asp:Label>
                    </td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">
                        &nbsp;</td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
                <tr>
                    <td class="auto-style7">


            <asp:Button ID="btnRemoveRole" runat="server" OnClick="btnRemoveRole_Click" Text="Remove Role" CssClass="explore-button" />
                    </td>
                    <td>&nbsp;</td>
                    <td>&nbsp;</td>
                </tr>
            </table>


        </div>
</asp:Content>