<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Cookie.aspx.cs" Inherits="Savor___Skill.cookie" %>

 <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
     <table style="width:100%;">
         <tr>
             <td class="auto-style17">
                <div class="image-container">
                   <asp:ImageButton ID="cookiebtn1" runat="server" ImageUrl="recipe/cookie/cookie1.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                    <div class="image-overlay">
                     cookie 1
                    </div>
                </div></td>               
             <td class="auto-style16">
                <div class="image-container">
                  <asp:ImageButton ID="cookiebtn2" runat="server" ImageUrl="recipe/cookie/cookie2.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                  <div class="image-overlay">
                     cookie 2
                </div>
             </div></td>
             <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn3" runat="server" ImageUrl="recipe/cookie/cookie3.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                     cookie 3
                </div>
             </div></td>
         </tr>
         <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn4" runat="server" ImageUrl="recipe/cookie/cookie4.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      cookie 4
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn5" runat="server" ImageUrl="recipe/cookie/cookie5.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      cookie 5
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn6" runat="server" ImageUrl="recipe/cookie/cookie6.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      cookie 6
                 </div>
                 </div></td>
         </tr>
          <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn7" runat="server" ImageUrl="recipe/cookie/cookie7.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      cookie 7
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn8" runat="server" ImageUrl="recipe/cookie/cookie8.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      cookie 8
                 </div>
                 </div></td>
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
       
        .auto-style16 {
            width: 512px;
            height: 239px;
        }

        .auto-style17 {
            width: 512px;
            height: 239px;
        }

        .auto-style18 {
            width: 512px;
            height: 239px;
        }

         .image-container {
            position: relative;
            overflow: hidden;
            margin-bottom: 20px;
            margin-top:20px;
         }

        .image-overlay {
           position: absolute;
           bottom: 2%;
           left: 20%;
           width: 56.5%;
           height: 40%;
           color: #FFFBE4; 
           font-size: 18px;
           font-weight: bold;
           opacity: 0;
           transition: opacity 0.3s ease;
           background: rgba(255, 179, 217, 0.5); 
           padding: 10px;
           text-align: center;
           line-height: 5; 
        }

        .image-container:hover .image-overlay {
            opacity: 1;
        }
        .auto-style19 {
            position: absolute;
            bottom: 400%;
            left: 20%;
            width: 56%;
            height: 40%;
            color: grey;
            font-size: 18px;
            font-weight: bold;
            opacity: 0;
            transition: opacity 0.3s ease;
            padding: 10px;
            text-align: center;
            line-height: 5; /* Adjust line-height for vertical centering */
        }
    </style>
        
</asp:Content>
