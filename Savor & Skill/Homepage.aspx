<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Homepage.aspx.cs" Inherits="Savor___Skill.Homepage" %>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
    <style>

      .ad-container{
          padding-bottom:100px;
      }
        
      .ad-image {
        display: block;
        margin: 0 auto; 
      }

      

      .ImageButtonStyle {
            width: 350px; 
            height: 350px; 
            display: block;
            margin: 0 auto;
            padding-bottom:100px;
      }



    

</style>



    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="ad-container">
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <asp:AdRotator ID="AdRotator1" runat="server" AdvertisementFile="~/slider.xml" CssClass="ad-image" />
                <asp:Timer ID="Timer1" runat="server" Interval="2500"></asp:Timer>
            </ContentTemplate>
        </asp:UpdatePanel>
    </div>

        <div class="Category">
        <table style="width:100%;">
            <tr>
                <td>
                    <asp:ImageButton ID="HomeCat1" runat="server" ImageUrl="recipe/HomePageImg/CAKE.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/CAKE.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/CAKE1.jpg'" CssClass="ImageButtonStyle" />
                </td>
                <td>
                    <asp:ImageButton ID="HomeCat2" runat="server" ImageUrl="recipe/HomePageImg/COOKIE.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/COOKIE.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/COOKIE1.jpg'" CssClass="ImageButtonStyle" />
                </td>
                <td>
                    <asp:ImageButton ID="HomeCat3" runat="server" ImageUrl="recipe/HomePageImg/PUFF.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/PUFF.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/PUFF1.jpg'" CssClass="ImageButtonStyle" />
                </td>
            </tr>
            <tr>
                <td>
                    <asp:ImageButton ID="HomeCat4" runat="server" ImageUrl="recipe/HomePageImg/MAINdish.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/MAINdish.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/MAINdish1.jpg'" CssClass="ImageButtonStyle" />
                </td>
                <td>
                    <asp:ImageButton ID="HomeCat5" runat="server" ImageUrl="recipe/HomePageImg/SIDEdish.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/SIDEdish.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/SIDEdish1.jpg'" CssClass="ImageButtonStyle" />
                </td>
                <td>
                    <asp:ImageButton ID="HomeCat6" runat="server" ImageUrl="recipe/HomePageImg/BREAD.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/BREAD.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/BREAD1.jpg'" CssClass="ImageButtonStyle" />

                </td>
            </tr>
         
        </table>
    </div>
</asp:Content>
