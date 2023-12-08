<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="Savor___Skill.Register" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    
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
            <table style="color:Red;background-color:#FEB3DC;font-size:100%;width:600px;">
                <tr>
    <td align="center" colspan="2" style="color:#663300;background-color:#FFFBE5;border-color:#F1BDD8;border-style:Solid;font-family:Arial Black;font-weight:bold;font-style:normal;">Sign Up for Your New Account</td>
</tr>
                <tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="NameLabel" runat="server">Name*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtName" runat="server" BackColor="#FFE4ED" AutoPostBack="True" OnTextChanged="txtName_TextChanged"></asp:TextBox>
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
        <%--<asp:RequiredFieldValidator ID="DOBRequired" runat="server" ErrorMessage="You must enter your birth date" ControlToValidate="cldDOB" ForeColor="Red">*</asp:RequiredFieldValidator>--%>
        <asp:Label ID="lblDOB" runat="server"></asp:Label>
    </td>
</tr>
<tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="AddressLabel" runat="server">Address*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtAddress" runat="server" BackColor="#FFE4ED" AutoPostBack="True" OnTextChanged="txtAddress_TextChanged"></asp:TextBox>
        <asp:RequiredFieldValidator ID="AddressRequired" runat="server" ErrorMessage="You must enter your home address" ControlToValidate="txtAddress" ForeColor="Red">*</asp:RequiredFieldValidator>
    </td>
</tr>
<tr>
    <td align="right" style="color:Red;">
        <asp:Label ID="ContactLabel" runat="server">Contact Number (0123456789)*:</asp:Label>
    </td>
    <td>
        <asp:TextBox ID="txtContact" runat="server" BackColor="#FFE4ED" AutoPostBack="True"></asp:TextBox>
        <asp:RequiredFieldValidator ID="ContactRequired" runat="server" ErrorMessage="You must enter your contact number, enter only number" ControlToValidate="txtContact" ForeColor="Red">*</asp:RequiredFieldValidator>
    </td>
</tr>
            </table>
            </br>
            <asp:Button ID="btnNext" runat="server" OnClick="btnNext_Click" Text="Next" />
            </br>
            </br>


            <asp:CreateUserWizard ID="CreateUserWizard1" runat="server" ForeColor="Red" BackColor="#FEB3DC" Width="411px" EnableTheming="True" CreateUserButtonText="Register" OnCreatedUser="CreateUserWizard1_CreatedUser">
                <WizardSteps>
                    <asp:CreateUserWizardStep ID="CreateUserWizardStep1" runat="server">
                        <ContentTemplate>
                            <table style="color:Red;background-color:#FEB3DC;font-size:100%;width:600px;">
                                <tr>
                                    <td align="center" colspan="2" style="color:#663300;background-color:#FFFBE5;border-color:#F1BDD8;border-style:Solid;font-family:Arial Black;font-weight:bold;font-style:normal;">Account Info</td>
                                </tr>
                                <tr>
                                    <td align="right">
                                        <asp:Label ID="UserNameLabel" runat="server" AssociatedControlID="UserName">Username*:</asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="UserName" runat="server" BackColor="#FFE4ED"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="UserNameRequired" runat="server" ControlToValidate="UserName" ErrorMessage="User Name is required." ForeColor="#FEB3DC" ToolTip="User Name is required." ValidationGroup="CreateUserWizard1">*</asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="right">
                                        <asp:Label ID="PasswordLabel" runat="server" AssociatedControlID="Password">Password*:</asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="Password" runat="server" BackColor="#FFE4ED" TextMode="Password"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="PasswordRequired" runat="server" ControlToValidate="Password" ErrorMessage="Password is required." ForeColor="#FEB3DC" ToolTip="Password is required." ValidationGroup="CreateUserWizard1">*</asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="right">
                                        <asp:Label ID="ConfirmPasswordLabel" runat="server" AssociatedControlID="ConfirmPassword">Confirm Password*:</asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="ConfirmPassword" runat="server" BackColor="#FFE4ED" TextMode="Password"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="ConfirmPasswordRequired" runat="server" ControlToValidate="ConfirmPassword" ErrorMessage="Confirm Password is required." ForeColor="#FEB3DC" ToolTip="Confirm Password is required." ValidationGroup="CreateUserWizard1">*</asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="right">
                                        <asp:Label ID="EmailLabel" runat="server" AssociatedControlID="Email">E-mail*:</asp:Label>
                                    </td>
                                    <td>
                                        <asp:TextBox ID="Email" runat="server" BackColor="#FFE4ED"></asp:TextBox>
                                        <asp:RequiredFieldValidator ID="EmailRequired" runat="server" ControlToValidate="Email" ErrorMessage="E-mail is required." ForeColor="#FEB3DC" ToolTip="E-mail is required." ValidationGroup="CreateUserWizard1">*</asp:RequiredFieldValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" colspan="2">
                                        <asp:CompareValidator ID="PasswordCompare" runat="server" ControlToCompare="Password" ControlToValidate="ConfirmPassword" Display="Dynamic" ErrorMessage="The Password and Confirmation Password must match." ForeColor="#FEB3DC" ValidationGroup="CreateUserWizard1"></asp:CompareValidator>
                                    </td>
                                </tr>
                                <tr>
                                    <td align="center" colspan="2" style="color:Red;">
                                        <asp:Literal ID="ErrorMessage" runat="server" EnableViewState="False"></asp:Literal>
                                    </td>
                                </tr>
                            </table>
                        </ContentTemplate>
                    </asp:CreateUserWizardStep>
                    <asp:CompleteWizardStep ID="CompleteWizardStep1" runat="server">
                    </asp:CompleteWizardStep>
                </WizardSteps>
                <TextBoxStyle BackColor="#FFE4ED" />
                <TitleTextStyle BackColor="#FFFBE5" BorderColor="#F1BDD8" BorderStyle="Solid" Font-Bold="True" Font-Italic="False" Font-Names="Arial Black" ForeColor="#663300" />
                <ValidatorTextStyle ForeColor="#FEB3DC" />
                <CreateUserButtonStyle BackColor="HotPink" ForeColor="#FFFBE5" />
                <LabelStyle Wrap="True" />
            </asp:CreateUserWizard>
        </div>
    </div>
</asp:Content>
