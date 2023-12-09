<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Savor___Skill.Login" %>

 <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

         <style>
             .loginbox{
                    padding-top:30px;
                    padding-bottom:30px;
                    text-align:center;       
                    width:411px;
                    margin-left:auto;
                    margin-right:auto;
             }

         </style>
     
     <div class="loginbox">
     <div _designerregion="0">

                     <asp:Login ID="LoginAcc" runat="server" ForeColor="Red" BackColor="#FEB3DC" Height="411px" OnAuthenticate="Login1_Authenticate" Width="411px" EnableTheming="True" PasswordLabelText="Password :   *" UserNameLabelText="Username :  *" RememberMeText=" Remember me next time." CreateUserText="Click here to Register" CreateUserUrl="~/CreateAccount/userInfo.aspx" DestinationPageUrl="~/AboutUs.aspx">
                         <CheckBoxStyle BackColor="White" BorderColor="#FFFBE5" BorderStyle="Dotted" ForeColor="HotPink" />
                         <LabelStyle Wrap="True" />
                         <LoginButtonStyle BackColor="HotPink" ForeColor="#FFFBE5" />
                         <TextBoxStyle BackColor="#FFE4ED" />
                         <TitleTextStyle BackColor="#FFFBE5" BorderColor="#F1BDD8" BorderStyle="Solid" Font-Bold="True" Font-Italic="False" Font-Names="Arial Black" ForeColor="#663300" />
                         <ValidatorTextStyle ForeColor="#FEB3DC" />
                     </asp:Login>

                     <asp:Label ID="lblMessage" runat="server"></asp:Label>


     </div>
     </div>
     
 </asp:Content>

