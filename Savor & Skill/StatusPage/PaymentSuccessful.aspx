<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="PaymentSuccessful.aspx.cs" Inherits="Savor___Skill.PaymentSuccessful" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">

<head runat="server">
    <title></title>
</head>

<body>
    <style>
        .Success{
            text-align:center;
            
        }

        .Success_text{
            color:#35A142 ;
            font-family: sans-serif;
            font-size:60px;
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
        <div class="Success">
            <asp:Image ID="Image1" runat="server" ImageUrl="~/recipe/success_icon.png" Height="215px" Width="219px"/>
            <br />
            <br />
            <div class="Success_text">
            PAYMENT
            <br />
            SUCCESSFULL !!!<br />
            </div>
        
            <br />
        
            <br />
        
        <asp:Button ID="btnSuccesful" runat="server" Text="Check Your Course Now &gt;&gt;" CssClass="explore-button" PostBackUrl="~/EnrollCourse.aspx" />

        </div>
    </form>
</body>
</html>
