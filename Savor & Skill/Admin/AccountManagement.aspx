<%@ Page Language="C#" MasterPageFile="~/Admin&Staff.Master" AutoEventWireup="true" CodeBehind="AccountManagement.aspx.cs" Inherits="Savor___Skill.Admin.AccountManagement" %>


<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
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
    </style>
            <div class="Title"> 
            <h2>Account Management</h2>

            <hr> 
        </div>
    <table style="width:100%;">


        <tr>
            <td colspan="3">Delete the account if the account is inactive for a long time or any desired reason.</td>
        </tr>
        <tr>
            <td colspan="3">1) List of accounts:</td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:GridView ID="gvAccountList" runat="server" AllowPaging="True" AllowSorting="True" AutoGenerateColumns="False" DataKeyNames="custID" DataSourceID="sdsAccountList">
                    <Columns>
                        <asp:CommandField ShowSelectButton="True" />
                        <asp:BoundField DataField="custID" HeaderText="custID" ReadOnly="True" SortExpression="custID" />
                        <asp:BoundField DataField="UserName" HeaderText="UserName" SortExpression="UserName" />
                        <asp:BoundField DataField="custName" HeaderText="custName" SortExpression="custName" />
                        <asp:BoundField DataField="LastActivityDate" HeaderText="LastActivityDate" SortExpression="LastActivityDate" />
                    </Columns>
                </asp:GridView>
                <asp:SqlDataSource ID="sdsAccountList" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Profile.custID, aspnet_Users.UserName, Profile.custName, aspnet_Users.LastActivityDate FROM Profile INNER JOIN aspnet_Users ON Profile.custID = aspnet_Users.UserId INNER JOIN aspnet_UsersInRoles ON aspnet_Users.UserId = aspnet_UsersInRoles.UserId INNER JOIN aspnet_Roles ON aspnet_UsersInRoles.RoleId = aspnet_Roles.RoleId WHERE (aspnet_Roles.RoleName &lt;&gt; 'super admin')"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td colspan="3">Choose an account row by clicking the &quot;Select&quot; to view the Profile information of the account selected.<br />
                Click the cell header to apply sorting.</td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">2) Detail of the account</td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:DetailsView ID="dvAccountDetails" runat="server" Height="50px" Width="100%" AutoGenerateRows="False" DataKeyNames="custID" DataSourceID="sdsAccountDetails">
                    <Fields>
                        <asp:BoundField DataField="custID" HeaderText="Customer ID" ReadOnly="True" SortExpression="custID" />
                        <asp:BoundField DataField="custName" HeaderText="Customer Name" SortExpression="custName" />
                        <asp:BoundField DataField="custDOB" HeaderText="Date Of Birth" SortExpression="custDOB" />
                        <asp:BoundField DataField="joinDate" HeaderText="Join Date" SortExpression="joinDate" />
                        <asp:BoundField DataField="noLessonReg" HeaderText="Number of Lesson Registered" SortExpression="noLessonReg" />
                        <asp:BoundField DataField="custAddress" HeaderText="Address" SortExpression="custAddress" />
                        <asp:BoundField DataField="custContact" HeaderText="Contact" SortExpression="custContact" />
                    </Fields>
                </asp:DetailsView>
                <asp:SqlDataSource ID="sdsAccountDetails" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT custID, custName, custDOB, joinDate, noLessonReg, custAddress, custContact FROM Profile WHERE (custID = @custID)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="gvAccountList" Name="custID" PropertyName="SelectedValue" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">Your account selection based on &nbsp;&quot;1)&quot;.</td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:DetailsView ID="dvSelectedAccount" runat="server" AutoGenerateRows="False" DataKeyNames="custID" DataSourceID="sdsSelectedAccount" Height="50px" Width="100%">
                    <Fields>
                        <asp:BoundField DataField="custID" HeaderText="Customer ID" ReadOnly="True" SortExpression="custID" />
                        <asp:BoundField DataField="UserName" HeaderText="UserName" SortExpression="UserName" />
                        <asp:BoundField DataField="custName" HeaderText="Customer Name" SortExpression="custName" />
                        <asp:BoundField DataField="LastActivityDate" HeaderText="Last Activity Date" SortExpression="LastActivityDate" />
                    </Fields>
                </asp:DetailsView>
                <asp:SqlDataSource ID="sdsSelectedAccount" runat="server" ConnectionString="Data Source=(LocalDB)\MSSQLLocalDB;AttachDbFilename=|DataDirectory|\SAVORSKILLDB.mdf;Integrated Security=True;Connect Timeout=30" ProviderName="System.Data.SqlClient" SelectCommand="SELECT Profile.custID, aspnet_Users.UserName, Profile.custName, aspnet_Users.LastActivityDate FROM aspnet_Users INNER JOIN Profile ON aspnet_Users.UserId = Profile.custID WHERE (Profile.custID = @custID)">
                    <SelectParameters>
                        <asp:ControlParameter ControlID="gvAccountList" Name="custID" PropertyName="SelectedValue" />
                    </SelectParameters>
                </asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:Button ID="btnDelete" runat="server" OnClick="btnDelete_Click" Text="Delete" CssClass="explore-button" />
            </td>
        </tr>
        <tr>
            <td colspan="3">
                &nbsp;</td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:Label ID="lblNoAccount" runat="server" ForeColor="Red"></asp:Label>
            </td>
        </tr>
        <tr>
            <td colspan="3">
                <asp:Label ID="lblConfirm" runat="server" ForeColor="Red" Text="Are you sure you want to delete this account? &lt;br /&gt; (Note: The process is irreversible after the account is deleted)"></asp:Label>
            </td>
        </tr>
        
        <tr>
            <td colspan="3">
                &nbsp;</td>
        </tr>
        
        <tr>
            <td>
                <asp:Button ID="btnYes" runat="server" OnClick="btnYes_Click" Text="Yes" CssClass="explore-button" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:Button ID="btnNo" runat="server" OnClick="btnNo_Click" Text="No" CssClass="explore-button" />
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
        <tr>
            <td>
                <asp:Label ID="lblUserInRole" runat="server" ForeColor="Red"></asp:Label>
            </td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>
    </table>

</asp:Content>
