<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Cake.aspx.cs" Inherits="Savor___Skill.Categories" %>

 <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table style="width:100%;">
         <tr>
             <td class="auto-style17">
                <div class="image-container">
                   <asp:ImageButton ID="cakebtn1" runat="server" ImageUrl="recipe/cake/cake1.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click" />
                    <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn1.ClientID %>')">
                     mini strawberry towel roll
                    </div>
                    </div>
                </td>               
             <td class="auto-style16">
                <div class="image-container">
                  <asp:ImageButton ID="cakebtn2" runat="server" ImageUrl="recipe/cake/cake2.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click" />
                  <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn2.ClientID %>')">
                     Oreo Matcha Cheesecake
                </div>
             </div></td>
             <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="cakebtn3" runat="server" ImageUrl="recipe/cake/cake3.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click" />
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn3.ClientID %>')">
                     Retro Strawberry Layer Cake
                </div>
             </div></td>
         </tr>
         <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:ImageButton ID="cakebtn4" runat="server" ImageUrl="recipe/cake/cake4.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click" />
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn4.ClientID %>')">
                      Summer square green tea matcha cake
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:ImageButton ID="cakebtn5" runat="server" ImageUrl="recipe/cake/cake5.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn5.ClientID %>')">
                      Peach Crispy Cake Roll
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="cakebtn6" runat="server" ImageUrl="recipe/cake/cake6.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn6.ClientID %>')">
                      Matcha Basque cheesecake
                 </div>
                 </div></td>
         </tr>
          <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:ImageButton ID="cakebtn7" runat="server" ImageUrl="recipe/cake/cake7.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn7.ClientID %>')">
                      Strawberry sandwich nude cake
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:ImageButton ID="cakebtn8" runat="server" ImageUrl="recipe/cake/cake8.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn8.ClientID %>')">
                      Sweet n sour blueberry roll
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="cakebtn9" runat="server" ImageUrl="recipe/cake/cake9.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cakebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cakebtn9.ClientID %>')">
                      Fried Taro Cake
                 </div>
                 </div></td>
         </tr>
     </table>
  
      <!-- Modal Popup for Cake Details -->
    <div id="cakeDetailsModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeDetailsModal()">&times;</span>
            <div id="cakeDetailsContent" runat="server" ClientIDMode="Static">
              
            </div>
        </div>
    </div>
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
           margin-left: 97px;
           margin-right: 0px;
           margin-top: 25px;
           position: absolute;
           bottom: 2%;      
           width: 270px;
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
        
        /* Styles for the Modal Popup */
        .modal {
            display: none;
            position: fixed;
            z-index: 1;
            left: 0;
            top: 0;
            width: 100%;
            height: 100%;
            overflow: auto;
            background-color: rgb(0,0,0);
            background-color: rgba(0,0,0,0.7);
        }

        .modal-content {
            position: relative;
            background-color: #fefefe;
            margin: 15% auto;
            padding: 20px;
            border: 1px solid #888;
            width: 80%;
        }

        .close {
            position: absolute;
            top: 0;
            right: 0;
            padding: 10px;
            font-size: 20px;
            cursor: pointer;
        }

        .booking_button {
            position: absolute;
            bottom: 10px;
            right: 10px;
            padding: 10px; 
            background-color: #4CAF50; 
            color: white; 
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>

<script type="text/javascript">
    // Function to show the Cake Details Modal
    function showDetails() {
        // Get the modal
        var modal = document.getElementById('cakeDetailsModal');

        // Get the content container
        var modalContent = document.getElementById('cakeDetailsContent');

        // Display the modal if the content container is found
        if (modalContent) {
            modal.style.display = 'block';
        } else {
            console.error('cakeDetailsContent not found.');
        }
    }

    function redirectToBookingPage() {
  
        window.location.href = 'EnrollCourse.aspx';
    }

    function closeDetailsModal() {
        // Get the modal
        var modal = document.getElementById('cakeDetailsModal');

        // Hide the modal
        modal.style.display = 'none';
    }

    function triggerOverlayClick(imageButtonClientId) {
        // Trigger click on the associated ImageButton
        var imageButton = document.getElementById(imageButtonClientId);
        if (imageButton) {
            imageButton.click();
        }
    }
</script>
    
</asp:Content>
