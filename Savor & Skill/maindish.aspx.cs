using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;


namespace Savor___Skill
{
    public partial class maindish : System.Web.UI.Page
    {
        // Define a class to represent dessert details
        public class maindishDetail
        {
            public string Name { get; set; }
            public string Description { get; set; }
            public string Type { get; set; }
        }

        //  list of dessert details
        private List<maindishDetail> maindishDetails = new List<maindishDetail>
        {
            new maindishDetail { Name = "maindish 1", Type = "maindish", Description = "This is a Stewed Beef Brisket Tomato & Potato. <br>"  +
                "Duration: 3 hours<br>" +
                "Time: 9.00am - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 24/1/2024 or 31/1/2024 (WEDNESDAY)<br>" +
                "Price: RM200.00" },
            new maindishDetail { Name = "maindish 2",Type = "maindish", Description = "This is a Tomato Rice . <br>" +
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 10/1/2024 or 17/1/2024 (SATURDAY)<br>" +
                "Price: RM200.00" },
            new maindishDetail { Name = "maindish 3",Type = "maindish", Description = "This is a Salmon with Lemon <br>" +
                "Duration: 3 hours<br>" +
                "Time: 9.00am - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 10/1/2024 or 17/1/2024 (SATURDAY)<br>" +
                "Price: RM200.00" },
            new maindishDetail { Name = "maindish 4",Type = "maindish", Description = "This is a Korean BuckWHeat Noodles<br>" +
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 24/1/2024 or 31/1/2024 (SATURDAY)<br>" +
                "Price: RM250.00" },
            new maindishDetail { Name = "maindish 5",Type = "maindish", Description = "This is a Braised beef noodles<br>" +
                "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 10/1/2024 or 17/1/2024 (SATURDAY)<br>" +
                "Price: RM270.00" },
            new maindishDetail { Name = "maindish 6",Type = "maindish", Description = "This is a Clam Pasta<br>"  +
                "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 24/1/2024 or 31/1/2024 (SATURDAY)<br>" +
                "Price: RM270.00" },
            
            // Add more maindish details as needed
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bind the maindish details to the image buttons
            BindmaindishDetails();
        }

        protected void BindmaindishDetails()
        {
            // Loop through each image button and set the command argument
            foreach (Control control in Page.Master.FindControl("ContentPlaceHolder1").Controls)
            {
                if (control is ImageButton)
                {
                    ImageButton imageButton = (ImageButton)control;

                    // Get the index of the dessert detail in the list
                    int index = int.Parse(imageButton.ID.Replace("maindishbtn", "")) - 1;

                    // Set the command argument to the index
                    imageButton.CommandArgument = index.ToString();
                    imageButton.Click += new ImageClickEventHandler(maindishbtn1_Click);
                }
            }
        }

        protected void maindishbtn1_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the index from the command argument
            int index = int.Parse(clickedButton.CommandArgument);

            // Get the maindish detail based on the index
            maindishDetail selectedmaindish = maindishDetails[index];

            // Set the details in the modal content
            Control maindishDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$maindishDetailsContent");
            if (maindishDetailsContent != null && maindishDetailsContent is HtmlGenericControl)
            {
                ((HtmlGenericControl)maindishDetailsContent).InnerHtml = $"<p>{selectedmaindish.Description}</p>";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }

       
    }
}
