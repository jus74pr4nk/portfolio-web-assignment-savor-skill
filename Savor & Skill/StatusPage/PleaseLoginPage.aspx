<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PleaseLoginPage.aspx.cs" Inherits="Savor___Skill.StatusPage.PleaseLoginPage" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <style>
        .PlsLogin{
            text-align:center;
        }

        .PlsLogin_text{
            color: #345C75;
            font-family: sans-serif;
            font-size:30px;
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
    <form id="form1" runat="server">
        <div class="PlsLogin">
            <asp:Image ID="Image1" runat="server" ImageUrl="~/recipe/PleaseLogin.png" />

            <div class="PlsLogin_text">

                Please create or login your account<br />
                To explore our amazing courses !!!<br />
                <br />
                <br />
                <asp:Button ID="btnExploreToCourses" runat="server" Text="Proceed to Login &gt;&gt;" CssClass="explore-button" PostBackUrl="~/Login.aspx" />

            </div>
        </div>
    </form>
</body>
</html>
