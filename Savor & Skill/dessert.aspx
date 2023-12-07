<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Dessert.aspx.cs" Inherits="Savor___Skill.dessert" %>

 <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table style="width:100%;">
         <tr>
             <td class="auto-style17">
                 <asp:ImageButton ID="dessertbtn1" runat="server" ImageUrl="recipe/dessert/Dessert1.jpg" OnMouseOver="this.src='recipe/dessert/Dessert1.jpg'" OnMouseOut="this.src='recipe/dessert/Dessert1.jpg'"  CssClass="auto-style6" Height="210px" Width="291px"/></td>               
             <td class="auto-style16">
                 <asp:ImageButton ID="dessertbtn2" runat="server" ImageUrl="recipe/dessert/Dessert2.jpg" OnMouseOver="this.src='recipe/dessert/Dessert2.jpg'" OnMouseOut="this.src='recipe/dessert/Dessert2.jpg'"  CssClass="auto-style12" Height="212px" Width="291px"/></td>
             <td class="auto-style18">
                 <asp:ImageButton ID="dessertbtn3" runat="server" ImageUrl="recipe/dessert/Dessert3.jpg" OnMouseOver="this.src='recipe/dessert/Dessert3.jpg'" OnMouseOut="this.src='recipe/dessert/Dessert3.jpg'"  CssClass="auto-style13" Height="210px" Width="291px"/></td>
         </tr>
         <tr>
             <td class="auto-style8">
    <asp:ImageButton ID="dessertbtn4" runat="server" ImageUrl="recipe/dessert/Dessert4.jpg" OnMouseOver="this.src='recipe/dessert/Dessert4.jpg'" OnMouseOut="this.src='recipe/dessert/Dessert4.jpg'"  CssClass="auto-style6" Height="210px" Width="291px"/></td>
             <td class="auto-style14">
    <asp:ImageButton ID="dessertbtn5" runat="server" ImageUrl="recipe/dessert/Dessert5.jpg" OnMouseOver="this.src='recipe/dessert/Dessert5.jpg'" OnMouseOut="this.src='recipe/dessert/Dessert5.jpg'"  CssClass="auto-style12" Height="212px" Width="291px"/></td>
             <td class="auto-style10">
    <asp:ImageButton ID="dessertbtn6" runat="server" ImageUrl="recipe/dessert/Dessert6.jpg" OnMouseOver="this.src='recipe/dessert/Dessert6.jpg'" OnMouseOut="this.src='recipe/dessert/Dessert6.jpg'"  CssClass="auto-style13" Height="210px" Width="291px"/></td>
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
        
</asp:Content>
