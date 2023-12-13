using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;

namespace Savor___Skill
{
    public partial class cookie : System.Web.UI.Page
    {
        // Define a class to represent cookie details
        public class cookieDetail
        {
            public string Name { get; set; }
            public string Description { get; set; }
            public string Type { get; set; }
        }

        //  list of cookie details
        private List<cookieDetail> cookieDetails = new List<cookieDetail>
        {
            new cookieDetail { Name = "cookie 1", Type = "cookie", Description = "This is a Three colour cookie. <br>"  +
                "Duration: 3 hours<br>" +
                "Time: 9.00am - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 20/2/2024 or 27/2/2024 (TUESDAY)<br>" +
                "Price: RM200.00" },
            new cookieDetail { Name = "cookie 2",Type = "cookie", Description = "This is a cranberrie cookie. <br>" +
                "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 20/2/2024 or 27/1/2024 (TUESDAY)<br>" +
                "Price: RM250.00" },
            new cookieDetail { Name = "cookie 3",Type = "cookie", Description = "This is a cartoon margarita cookies <br>" +
                "Duration: 3 hours<br>" +
                "Time: 9.00am - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 9/1/2024 or 16/1/2024 (TUESDAY)<br>" +
                "Price: RM250.00" },
            new cookieDetail { Name = "cookie 4",Type = "cookie", Description = "This is a flower cookies<br>" +
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 9/3/2024 or 16/3/2024 (TUESDAY)<br>" +
                "Price: RM250.00" },
            new cookieDetail { Name = "cookie 5",Type = "cookie", Description = "This is a Butter Sandwich Cookies<br>" +
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 20/1/2024 or 27/1/2024 (TUESDAY)<br>" +
                "Price: RM260.00" },
            new cookieDetail { Name = "cookie 6",Type = "cookie", Description = "This is a Soft Lemon Curd Cookies<br>"  +
                "Duration: 3 hours<br>" +
                "Time: 1.00pm - 6.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 23/1/2024 or 30/1/2024 (TUESDAY)<br>" +
                "Price: RM260.00" },
            new cookieDetail { Name = "cookie 7",Type = "cookie", Description = "This is a Chocolate Caramel Cookies<br>"  +
                 "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 23/1/2024 or 30/1/2024 (TUESDAY)<br>" +
                "Price: RM230.00" },
            new cookieDetail { Name = "cookie 8",Type = "cookie", Description = "This is a Chocolate Mochi Cookies<br>" +
                 "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 9/1/2024 or 16/1/2024 (TUESDAY)<br>" +
                "Price: RM230.00" },
            new cookieDetail { Name = "cookie 9",Type = "cookie", Description = "This is a Peanut cookie<br>" +
                 "Duration: 3 hours<br>" +
                "Time: 9.00am - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 23/1/2024 or 30/1/2024 (TUESDAY)<br>" +
                "Price: RM230.00" },
            
            // Add more cookie details as needed
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bind the cookie details to the image buttons
            BindcookieDetails();
        }

        protected void BindcookieDetails()
        {
            // Loop through each image button and set the command argument
            foreach (Control control in Page.Master.FindControl("ContentPlaceHolder1").Controls)
            {
                if (control is ImageButton)
                {
                    ImageButton imageButton = (ImageButton)control;

                    // Get the index of the cookie detail in the list
                    int index = int.Parse(imageButton.ID.Replace("cookiebtn", "")) - 1;

                    // Set the command argument to the index
                    imageButton.CommandArgument = index.ToString();
                    imageButton.Click += new ImageClickEventHandler(cookiebtn1_Click);
                }
            }
        }

        protected void cookiebtn1_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the index from the command argument
            int index = int.Parse(clickedButton.CommandArgument);

            // Get the cookie detail based on the index
            cookieDetail selectedcookie = cookieDetails[index];

            // Set the details in the modal content
            Control cookieDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$cookieDetailsContent");
            if (cookieDetailsContent != null && cookieDetailsContent is HtmlGenericControl)
            {
                ((HtmlGenericControl)cookieDetailsContent).InnerHtml = $"<p>{selectedcookie.Description}</p>";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }
    }
}
