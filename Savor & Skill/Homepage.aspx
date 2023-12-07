<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Homepage.aspx.cs" Inherits="Savor___Skill.Homepage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>

      .ad-container{
          padding-bottom:100px;
          padding-top:50px;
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

      .btnPrevious {
            width: 375px;
            text-align:right;
      }
      .btnNext {
            width: 375px;
            text-align:left;
      }

      .imageSlider{
            width:600px;

      }

    

        .auto-style6 {
            width: 637px;
            height: 168px;
        }

    

    </style>



    <asp:ScriptManager ID="ScriptManager1" runat="server"></asp:ScriptManager>
    <div class="ad-container">
        <asp:UpdatePanel ID="UpdatePanel1" runat="server">
            <ContentTemplate>
                <asp:Timer ID="Timer1" runat="server" Interval="2500"></asp:Timer>

                <table style="width:100%;">
                    <tr>
                        <td class="btnPrevious">
                            <asp:Button ID="btnPrevious" runat="server" Text="<" BackColor="#FF99CC" BorderColor="White" ForeColor="#FFFBE4" />
                        </td>
                        <td class="imageSlider">
                            <asp:AdRotator ID="AdRotator1" runat="server" AdvertisementFile="~/slider.xml" CssClass="ad-image" />
                        </td>
                        <td class="btnNext">
                            <asp:Button ID="btnNext" runat="server" Text=">" BackColor="#FF99CC" BorderColor="White" ForeColor="#FFFBE4" />
                        </td>
                    </tr>
                </table>

            </ContentTemplate>
        </asp:UpdatePanel>
    </div>

        <div class="Category">
        <table style="width:100%;">
            <tr>
                <td>
                    <asp:ImageButton ID="HomeCat1" runat="server" ImageUrl="recipe/HomePageImg/CAKE.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/CAKE.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/CAKE1.jpg'" CssClass="ImageButtonStyle" OnClick="HomeCat1_Click" />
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
            <h2>Please drop your command here!</h2><br />
            <input id="Text1" class="auto-style6" type="text" /></div>
</asp:Content>
