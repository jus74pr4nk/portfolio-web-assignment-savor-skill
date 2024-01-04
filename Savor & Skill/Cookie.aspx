<%@ Page Language="C#" MasterPageFile="~/Main.Master" AutoEventWireup="true" CodeBehind="Cookie.aspx.cs" Inherits="Savor___Skill.cookie" %>

 <asp:Content ID="Content1" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <table style="width:100%;">
         <tr>
             <td class="auto-style17">
                <div class="image-container">
                   <asp:ImageButton ID="cookiebtn1" runat="server" ImageUrl="recipe/cookie/cookie1.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click" />
                    <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn1.ClientID %>')">
                     Three colour cookie
                    </div>
                </div></td>               
             <td class="auto-style16">
                <div class="image-container">
                  <asp:ImageButton ID="cookiebtn2" runat="server" ImageUrl="recipe/cookie/cookie2.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click"/>
                  <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn2.ClientID %>')">
                     cranberrie cookie
                </div>
             </div></td>
             <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn3" runat="server" ImageUrl="recipe/cookie/cookie3.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn3.ClientID %>')">
                     cartoon margarita cookies
                </div>
             </div></td>
         </tr>
         <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn4" runat="server" ImageUrl="recipe/cookie/cookie4.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn4.ClientID %>')">
                      flower cookies
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn5" runat="server" ImageUrl="recipe/cookie/cookie5.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn5.ClientID %>')">
                      Butter Sandwich Cookies
                 </div>
                 </div></td>
              <td class="auto-style18">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn6" runat="server" ImageUrl="recipe/cookie/cookie6.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn6.ClientID %>')">
                      Soft Lemon Curd Cookies
                 </div>
                 </div></td>
         </tr>
          <tr>
              <td class="auto-style17">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn7" runat="server" ImageUrl="recipe/cookie/cookie7.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn7.ClientID %>')">
                      Chocolate Caramel Cookies
                 </div>
                 </div></td>               
              <td class="auto-style16">
                 <div class="image-container">
                 <asp:ImageButton ID="cookiebtn8" runat="server" ImageUrl="recipe/cookie/cookie8.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click"/>
                 <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn8.ClientID %>')">
                      Chocolate Mochi Cookies
                 </div>
                 </div></td>
              <td class="auto-style18">
             <div class="image-container">
             <asp:ImageButton ID="cookiebtn9" runat="server" ImageUrl="recipe/cookie/cookie9.jpg" CssClass="auto-style6" Height="270px" Width="291px" OnClick="cookiebtn_Click"/>
             <div class="image-overlay" onclick="triggerOverlayClick('<%= cookiebtn9.ClientID %>')">
                      Peanut cookie
            </div>
             </div></td>
         </tr>
     </table>
           <!-- Modal Popup for cookie Details -->
    <div id="cookieDetailsModal" class="modal">
        <div class="modal-content">
            <span class="close" onclick="closeDetailsModal()">&times;</span>
            <div id="cookieDetailsContent" runat="server" ClientIDMode="Static">
              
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
            padding: 10px; /* Add padding for better visibility */
            background-color: #4CAF50; /* Add a background color */
            color: white; /* Set text color to white */
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }
    </style>

<script type="text/javascript">
    // Function to show the Cookie Details Modal
    function showDetails() {
        // Get the modal
        var modal = document.getElementById('cookieDetailsModal');

        // Get the content container
        var modalContent = document.getElementById('cookieDetailsContent');

        // Display the modal if the content container is found
        if (modalContent) {
            modal.style.display = 'block';
        } else {
            console.error('cookieDetailsContent not found.');
        }
    }

    function redirectToBookingPage() {
        // Assuming "BookingPage.aspx" is the desired booking page
        window.location.href = 'EnrollCourse.aspx';
    }

    // Function to close the cookie Details Modal
    function closeDetailsModal() {
        // Get the modal
        var modal = document.getElementById('cookieDetailsModal');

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
