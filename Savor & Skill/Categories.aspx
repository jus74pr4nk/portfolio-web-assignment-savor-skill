<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Categories.aspx.cs" Inherits="Savor___Skill.Categories" %>

 <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
     <table style="width:100%;">
         <tr>
             <td class="auto-style17">
                 <asp:ImageButton ID="cake1btn" runat="server" ImageUrl="recipe/cake/cake1.jpg" OnMouseOver="this.src='recipe/cake/cake1.jpg'" OnMouseOut="this.src='recipe/cake/cake1.jpg'"  CssClass="auto-style6" Height="210px" Width="291px"/></td>               
             <td class="auto-style16">
                 <asp:ImageButton ID="cake2btn" runat="server" ImageUrl="recipe/cake/cake2.jpg" OnMouseOver="this.src='recipe/cake/cake2.jpg'" OnMouseOut="this.src='recipe/cake/cake2.jpg'"  CssClass="auto-style12" Height="212px" Width="291px"/></td>
             <td class="auto-style18">
                 <asp:ImageButton ID="cake3btn" runat="server" ImageUrl="recipe/cake/cake3.jpg" OnMouseOver="this.src='recipe/cake/cake3.jpg'" OnMouseOut="this.src='recipe/cake/cake3.jpg'"  CssClass="auto-style13" Height="210px" Width="291px"/></td>
         </tr>
         <tr>
             <td class="auto-style8">
    <asp:ImageButton ID="cakebtn4" runat="server" ImageUrl="recipe/cake/cake4.jpg" OnMouseOver="this.src='recipe/cake/cake4.jpg'" OnMouseOut="this.src='recipe/cake/cake4.jpg'"  CssClass="auto-style6" Height="210px" Width="291px"/></td>
             <td class="auto-style14">
    <asp:ImageButton ID="cakebtn5" runat="server" ImageUrl="recipe/cake/cake5.jpg" OnMouseOver="this.src='recipe/cake/cake5.jpg'" OnMouseOut="this.src='recipe/cake/cake5.jpg'"  CssClass="auto-style12" Height="212px" Width="291px"/></td>
             <td class="auto-style10">
    <asp:ImageButton ID="cakebtn6" runat="server" ImageUrl="recipe/cake/cake6.jpg" OnMouseOver="this.src='recipe/cake/cake6.jpg'" OnMouseOut="this.src='recipe/cake/cake6.jpg'"  CssClass="auto-style13" Height="210px" Width="291px"/></td>
         </tr>
         <tr>
             <td class="auto-style8">
    <asp:ImageButton ID="cakebtn7" runat="server" ImageUrl="recipe/cake/cake7.jpg" OnMouseOver="this.src='recipe/cake/cake7.jpg'" OnMouseOut="this.src='recipe/cake/cake7.jpg'"  CssClass="auto-style6" Height="210px" Width="291px"/></td>
             <td class="auto-style14">
    <asp:ImageButton ID="cakebtn8" runat="server" ImageUrl="recipe/cake/cake8.jpg" OnMouseOver="this.src='recipe/cake/cake8.jpg'" OnMouseOut="this.src='recipe/cake/cake8.jpg'"  CssClass="auto-style12" Height="212px" Width="291px"/></td>
             <td class="auto-style10">
    <asp:ImageButton ID="cakebtn9" runat="server" ImageUrl="recipe/cake/cake9.jpg" OnMouseOver="this.src='recipe/cake/cake9.jpg'" OnMouseOut="this.src='recipe/cake/cake9.jpg'"  CssClass="auto-style13" Height="210px" Width="291px"/></td>
         </tr>
     </table>
 </asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style6 {
            margin-left: 97px;
            margin-right: 0px;
            margin-top: 25px;
        }
        .auto-style8 {
            width: 395px;
            height: 289px;
        }
        .auto-style10 {
            width: 352px;
            height: 289px;
        }
        .auto-style12 {
            margin-left: 130px;
            margin-right: 0px;
            margin-top: 27px;
        }
        .auto-style13 {
            margin-left: 139px;
            margin-right: 0px;
            margin-top: 28px;
        }
        .auto-style14 {
            width: 388px;
        }
        .auto-style16 {
            width: 388px;
            height: 270px;
        }
        .auto-style17 {
            width: 395px;
            height: 270px;
        }
        .auto-style18 {
            width: 352px;
            height: 270px;
        }
    </style>
    <script type="text/javascript">
        function showCategory(category) {
            var cakeImages = ['cake1', 'cake2', 'cake3', 'cake4', 'cake5', 'cake6', 'cake7', 'cake8', 'cake9'];
            var cookieImage = 'cookie1';

            // Hide all cake images
            for (var i = 0; i < cakeImages.length; i++) {
                var img = document.getElementById(cakeImages[i] + 'btn');
                img.style.display = 'none';
            }

            // Show the selected category images
            for (var i = 0; i < cakeImages.length; i++) {
                var img = document.getElementById(cakeImages[i] + 'btn');
                if (category === 'cake') {
                    img.style.display = 'block';
                } else {
                    img.style.display = 'none';
                }
            }

            // Show the cookie image if the category is 'cookie'
            if (category === 'cookie') {
                var cookieImg = document.getElementById(cookieImage + 'btn');
                cookieImg.style.display = 'block';
            }
        }
    </script>
</asp:Content>
