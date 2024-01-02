<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="recipe.aspx.cs" Inherits="Savor___Skill.recipe" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">



    <table style="width:100%;">
        <tr>
            <td>Course name:</td>
            <td>
                <asp:Label ID="lblfoodname" runat="server" ></asp:Label>
            </td>
        </tr>
        <tr>
            <td>Date:</td>
            <td>
                <asp:Label ID="lbldate" runat="server" ></asp:Label>
            </td>
        </tr>
        <tr>
            <td>Time:</td>
            <td>
                <asp:Label ID="lbltime" runat="server" ></asp:Label>
            </td>
        </tr>

        <tr>
            <td>Ingredient:</td>
            <td>
                <asp:Literal ID="Literalingredient" runat="server"></asp:Literal>
               
            </td>
        </tr>

        <tr>
            <td>Recipe:</td>
            <td>
                <asp:Literal ID="Literalrecipe" runat="server"></asp:Literal>             
            </td>
        </tr>

    </table>



</asp:Content>