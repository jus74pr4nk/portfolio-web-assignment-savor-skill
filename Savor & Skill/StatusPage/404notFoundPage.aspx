<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="404notFoundPage.aspx.cs" Inherits="Savor___Skill.ErrorPage.WebForm1" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <style>
        .not-found{
            text-align:center;
        }

        .Title{
            color: #EC3B83;
            font-family: sans-serif;

        }

        .not-found_text{
            color: #345C75;
            font-family: sans-serif;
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
        <div class="not-found">
            <asp:Image ID="Image1" runat="server" ImageUrl="~/recipe/404-Error-Page-Donut-Template.jpg" Height="267px" Width="613px" />
            <br />
            <h1 class="Title">Ooopsy something wrong....</h1>
            <br />
            <div class="not-found_text">
            It seems we cannot find what you searched.
            <br />
            The page you were looking for doesn&#39;t exist, it is not available or was loading incorrectly<br />
            Sorry please try again !!!
            </div>
            <br />
            <br />
            <br />
            <asp:Button ID="btnGoBackToHome" runat="server" Text="Go Back To Home &gt;&gt;" CssClass="explore-button" PostBackUrl="~/Homepage.aspx" />
        </div>
    </form>
</body>
</html>
