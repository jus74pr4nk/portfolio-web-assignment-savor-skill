<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Bread.aspx.cs" Inherits="Savor___Skill.bread" %>

 <asp:content id="content1" contentplaceholderid="contentplaceholder1" runat="server">
     <table style="width:100%;">
         <tr>
             <td class="auto-style17">
                <div class="image-container">
                   <asp:imagebutton id="breadbtn1" runat="server" imageurl="recipe/Bread/bread1.jpg" cssclass="auto-style6" height="210px" width="291px" />
                    <div class="image-overlay">
                     cake 1
                    </div>
                </div></td>               
             <td class="auto-style16">
                <div class="image-container">
                  <asp:imagebutton id="breadbtn2" runat="server" imageurl="recipe/Bread/bread2.jpg" cssclass="auto-style6" height="210px" width="291px" />
                  <div class="image-overlay">
                     cake 2
                </div>
             </div></td>
             <td class="auto-style18">
                 <div class="image-container">
                 <asp:imagebutton id="breadbtn3" runat="server" imageurl="recipe/Bread/bread3.jpg" cssclass="auto-style6" height="210px" width="291px" />
                 <div class="image-overlay">
                     cake 3
                </div>
             </div></td>
         </tr>
         <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:imagebutton id="breadbtn4" runat="server" imageurl="recipe/Bread/bread4.jpg" cssclass="auto-style6" height="210px" width="291px" />
                 <div class="image-overlay">
                      cake 4
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:imagebutton id="breadbtn5" runat="server" imageurl="recipe/Bread/bread5.jpg" cssclass="auto-style6" height="210px" width="291px" />
                 <div class="image-overlay">
                      cake 5
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:imagebutton id="breadbtn6" runat="server" imageurl="recipe/Bread/bread6.jpg" cssclass="auto-style6" height="210px" width="291px" />
                 <div class="image-overlay">
                      cake 6
                 </div>
                 </div></td>
         </tr>
          <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:imagebutton id="breadbtn7" runat="server" imageurl="recipe/Bread/bread7.jpg" cssclass="auto-style6" height="210px" width="291px" />
                 <div class="image-overlay">
                      cake 7
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:imagebutton id="breadbtn8" runat="server" imageurl="recipe/Bread/bread8.jpg" cssclass="auto-style6" height="210px" width="291px" />
                 <div class="image-overlay">
                      cake 8
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:imagebutton id="breadbtn9" runat="server" imageurl="recipe/Bread/bread9.jpg" cssclass="auto-style6" height="210px" width="291px" />
                 <div class="image-overlay">
                      cake 9
                 </div>
                 </div></td>
              
         </tr>
     </table>
 </asp:content>
<asp:content id="content2" runat="server" contentplaceholderid="head">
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
           color: #fffbe4; 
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
            line-height: 5; /* adjust line-height for vertical centering */
        }
    </style>
        
</asp:content>
