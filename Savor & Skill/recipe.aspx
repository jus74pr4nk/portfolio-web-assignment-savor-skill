<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="recipe.aspx.cs" Inherits="Savor___Skill.recipe" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>
        .TitleHR {
            background: #345C75;
            height: 5px;
            border:0;
            margin:15px auto;
            width: 60%;
            
        }
        .auto-style6{
            color: #FF4081;
            text-align:left;
        } 

        .auto-style6 hr{
            background: #CCCCFF;
            height: 3px;
            border: 0;
            text-align: left;
            width: 10%; 
            margin: 0;
        }

        table{
            font-size:large;
        }
    </style>


    <table style="width:100%;">
        <tr>
            <td colspan="2" style=" text-align:center;">
                <br />
                <br />
                <br />
                <asp:Label ID="lblfoodname" runat="server" ForeColor="#345C75" Font-Size="XX-Large"></asp:Label>
                <br />
                <hr class="TitleHR">
            </td>
        </tr>
        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>
        <tr>
            <td class="auto-style6">Date:<br />
                <hr />
            </td>
            <td class="auto-style6">
                Time:<br />
                <hr />
            </td>
        </tr>
        <tr>
            <td >
                <asp:Label ID="lbldate" runat="server" ></asp:Label>
            </td>
            <td >
                <asp:Label ID="lbltime" runat="server" ></asp:Label>
            </td>
        </tr>
        <tr>
            <td class="auto-style6">&nbsp;</td>
            <td>
                &nbsp;</td>
        </tr>

        <tr>
            <td class="auto-style6" colspan="2">Ingredient:<br />
               <hr />

            </td>
        </tr>

        <tr>
            <td colspan="2">
                <asp:Literal ID="Literalingredient" runat="server"></asp:Literal>
               
            </td>
        </tr>

        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>

        <tr>
            <td colspan="2"  class="auto-style6">Recipe:<br />
                <hr />
            </td>
        </tr>

        <tr>
            <td colspan="2">
                <asp:Literal ID="Literalrecipe" runat="server"></asp:Literal>             
            </td>
        </tr>

        <tr>
            <td colspan="2">&nbsp;</td>
        </tr>

    </table>



</asp:Content>
<asp:Content ID="Content2" runat="server" contentplaceholderid="head">
    <style type="text/css">
        .auto-style6 {
            width: 279px;
        }
    </style>
</asp:Content>
