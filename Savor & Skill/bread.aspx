<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Bread.aspx.cs" Inherits="Savor___Skill.bread" %>

 <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder2" runat="server">
     <table style="width:100%;">
         <tr>
             <td class="auto-style17">
                <div class="image-container">
                   <asp:ImageButton ID="breadbtn1" runat="server" ImageUrl="recipe/Bread/bread1.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                    <div class="image-overlay">
                     Cake 1
                    </div>
                </div></td>               
             <td class="auto-style16">
                <div class="image-container">
                  <asp:ImageButton ID="breadbtn2" runat="server" ImageUrl="recipe/Bread/bread2.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                  <div class="image-overlay">
                     Cake 2
                </div>
             </div></td>
             <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="breadbtn3" runat="server" ImageUrl="recipe/Bread/bread3.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                     Cake 3
                </div>
             </div></td>
         </tr>
         <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:ImageButton ID="breadbtn4" runat="server" ImageUrl="recipe/Bread/bread4.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      Cake 4
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:ImageButton ID="breadbtn5" runat="server" ImageUrl="recipe/Bread/bread5.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      Cake 5
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="breadbtn6" runat="server" ImageUrl="recipe/Bread/bread6.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      Cake 6
                 </div>
                 </div></td>
         </tr>
          <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:ImageButton ID="breadbtn7" runat="server" ImageUrl="recipe/Bread/bread7.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      Cake 7
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:ImageButton ID="breadbtn8" runat="server" ImageUrl="recipe/Bread/bread8.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      Cake 8
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="breadbtn9" runat="server" ImageUrl="recipe/Bread/bread9.jpg" CssClass="auto-style6" Height="210px" Width="291px" />
                 <div class="image-overlay">
                      Cake 9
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
