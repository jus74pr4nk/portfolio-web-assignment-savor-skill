<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Course.aspx.cs" Inherits="Savor___Skill.Course" %>
<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .course-container {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }

        .course-item {
            border: 1px solid #ddd;
            padding: 16px;
            text-align: left;
            color: #333;
            background-color: #fff;
            box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
            transition: background-color 0.3s ease;
        }

        .coursehead {
            background-color: #FF99CC;
            font-weight: bold;
            text-align:center;
            color:#FFFBE4;
        }

        .coursebody {
            border: 1px solid #ddd;
            background-color: #CCCCFF;
        }



        .auto-style6 {
            height: 228px;
        }
        .auto-style7 {
            width: 300px;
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



        .auto-style8 {
            height: 54px;
        }
        .auto-style9 {
            width: 300px;
            height: 54px;
        }


        .Title h2 {
            padding-top: 50px;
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
        <h2>COURSES</h2>
        <hr> 
    </div>
    
    <table class="course-container">
        <tr>
            <td></td>
            <td class="course-item coursehead" style="width: 300px">Mini Strawberry Towel Roll</td>
            <td></td>
            <td class="course-item coursehead" style="width: 300px">Cartoon Margarita Cookies</td>
            <td></td>
            <td class="course-item coursehead" style="width: 300px">Crispy Sweet Potato Balls</td>
            <td></td>
        </tr>
        <tr>
            <td class="auto-style6"></td>
            <td class="course-item coursebody" style="width: 300px; height: 228px;">
                <asp:Image ID="Image1" runat="server" ImageUrl="~/recipe/cake/cake1.jpg" style="width: 300px; height: 250px; padding-bottom:10px;"/>
                <div style="text-align:right;">
                <asp:Button ID="Button1" runat="server" Text="More Detail &gt;&gt;" CssClass="explore-button" />
                </div>
            </td>
            <td class="auto-style6"></td>
            <td class="course-item coursebody"  style="width: 275px; height: 228px;">
                <asp:Image ID="Image2" runat="server" ImageUrl="~/recipe/cookie/cookie3.jpg" style="width: 300px; height: 250px; padding-bottom:10px;"/>
                <div style="text-align:right;">
                <asp:Button ID="Button2" runat="server" Text="More Detail &gt;&gt;" CssClass="explore-button" />
                    </div>
            </td>
           
            <td class="auto-style6"></td>
                <td class="course-item coursebody"  style="width: 275px; height: 228px;">
                <asp:Image ID="Image3" runat="server" ImageUrl="~/recipe/SideDish/SideDish6.jpg" style="width: 300px; height: 250px; padding-bottom:10px;"/>
                    <div style="text-align:right;">
                    <asp:Button ID="Button3" runat="server" Text="More Detail &gt;&gt;" CssClass="explore-button" />
                </div>
            </td>
            <td class="auto-style6">&nbsp;</td>
        </tr>

        
        <tr>
            <td>&nbsp;</td>
            <td class="auto-style7">&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
            <td>&nbsp;</td>
        </tr>

        
    </table>
</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">

</asp:Content>
