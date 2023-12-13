<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Homepage.aspx.cs" Inherits="Savor___Skill.Homepage" %>

<asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <style>

      .ad-container{
          padding-bottom:100px;
          padding-top:50px;
          padding-bottom:50px;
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
            padding-bottom:50px;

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


      .Catbox h3{
        flex-basis: 48%;
        border-radius: 7px;
        position: relative;
        text-align: center;
        color: #FEB3DD;


      }

        .Catbox h3::after{
            content: '';
            height: 3px;
            width: 0;
            background: #FEB3DD;
            position: absolute;
            left: 0;
            bottom: -6px;
            transition: 0.5s;
            padding-bottom:50px;
        }

        .Category h3:hover::after{
            width: 90%;
    
        }
        #CAT {
            width: 100%;
            padding: 70px 0;
            background: #CCCCFF;
        }



        .title-text{
            text-align: center;
            padding-bottom:70px;

        }

        .title-text p{
            margin:auto;
            font-size: 20px;
            color:#ffffff;
            font-weight: bold;
            position: relative;
            z-index:1;
            display: inline-block;
            padding-left: 10px;
        }

            .title-text p::after {
                content: '';
                width: 137px;
                height: 75px;
                background: linear-gradient(#FDEA9F,#FF7396);
                position: absolute;
                top: -30px;
                left: 0;
                z-index: -1;
                transform: rotate(10deg);
                border-top-left-radius: 87.5px;
                border-bottom-right-radius: 87.5px;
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
    <section id="CAT">
        <div class="Category">
            <div class="title-text">
                <p>Our Courses</p>
                </div>
        <table style="width:100%;">
            <tr>
                <td>
                    <asp:ImageButton ID="HomeCat1" runat="server" ImageUrl="recipe/HomePageImg/CAKE.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/CAKE.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/CAKE1.jpg'" CssClass="ImageButtonStyle" OnClick="HomeCat1_Click" PostBackUrl="~/Cake.aspx"/>


                    
                </td>
                <td>
          <asp:ImageButton ID="HomeCat2" runat="server" ImageUrl="recipe/HomePageImg/COOKIE.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/COOKIE.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/COOKIE1.jpg'" CssClass="ImageButtonStyle" PostBackUrl="~/Cookie.aspx" />          

                </td>
                <td>
                    <asp:ImageButton ID="HomeCat3" runat="server" ImageUrl="recipe/HomePageImg/PUFF.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/PUFF.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/PUFF1.jpg'" CssClass="ImageButtonStyle" PostBackUrl="~/Dessert.aspx" />

                </td>
            </tr>
            <tr>
                <td>
                    <asp:ImageButton ID="HomeCat4" runat="server" ImageUrl="recipe/HomePageImg/MAINdish.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/MAINdish.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/MAINdish1.jpg'" CssClass="ImageButtonStyle" PostBackUrl="~/Maindish.aspx" />

                </td>
                <td>
                    <asp:ImageButton ID="HomeCat5" runat="server" ImageUrl="recipe/HomePageImg/SIDEdish.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/SIDEdish.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/SIDEdish1.jpg'" CssClass="ImageButtonStyle" PostBackUrl="~/SideDish.aspx" />

                </td>
                <td>
                    <asp:ImageButton ID="HomeCat6" runat="server" ImageUrl="recipe/HomePageImg/BREAD.jpg"
                        OnMouseOut="this.src='recipe/HomePageImg/BREAD.jpg'"
                        OnMouseOver="this.src='recipe/HomePageImg/BREAD1.jpg'" CssClass="ImageButtonStyle" PostBackUrl="~/Bread.aspx" />

                </td>
            </tr>
         
        </table>
            <br />
            </div>
        </section>
</asp:Content>
