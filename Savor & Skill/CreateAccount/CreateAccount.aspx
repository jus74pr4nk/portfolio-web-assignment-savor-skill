<%@ Page Title="" Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="CreateAccount.aspx.cs" Inherits="Savor___Skill.CreateAccount.CreateAccount" %>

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
            <asp:Label ID="lblUserName" runat="server" Visible="False"></asp:Label>
            <asp:Label ID="lblDOB" runat="server" Visible="False"></asp:Label>
            <asp:Label ID="lblAddress" runat="server" Visible="False"></asp:Label>
            <asp:Label ID="lblContact" runat="server" Visible="False"></asp:Label>
            <br />
            <asp:CreateUserWizard ID="CreateUserWizard1" runat="server" ForeColor="Red" BackColor="#FEB3DC" Width="600px" EnableTheming="True" CreateUserButtonText="Register" OnCreatedUser="CreateUserWizard1_CreatedUser" ContinueDestinationPageUrl="~/Login.aspx">
            <WizardSteps>
                <asp:CreateUserWizardStep ID="CreateUserWizardStep1" runat="server">
                </asp:CreateUserWizardStep>
                <asp:CompleteWizardStep ID="CompleteWizardStep1" runat="server">
                </asp:CompleteWizardStep>
            </WizardSteps>
            <TextBoxStyle BackColor="#FFE4ED" />
            <TitleTextStyle BackColor="#FFFBE5" BorderColor="#F1BDD8" BorderStyle="Solid" Font-Bold="True" Font-Italic="False" Font-Names="Arial Black" ForeColor="#663300" />
            <CreateUserButtonStyle BackColor="HotPink" ForeColor="#FFFBE5" />
            <LabelStyle Wrap="True" />
            </asp:CreateUserWizard>
    </div>
</asp:Content>
