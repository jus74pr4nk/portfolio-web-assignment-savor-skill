using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using static Savor___Skill.bread;

namespace Savor___Skill
{
    public partial class bread : System.Web.UI.Page
    {
        // Define a class to represent bread details
        public class breadDetail
        {
            public string Name { get; set; }
            public string Description { get; set; }
            public string Type { get; set; }
        }

        //  list of bread details
        private List<breadDetail> breadDetails = new List<breadDetail>
        {
            new breadDetail { Name = "bread 1", Type = "bread", Description = "This is a Hong Kong style puff pastry pineapple buns. <br>"  +
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 25/1/2024 or 1/2/2024 (THURDAY)<br>" +
                "Price: RM200.00" },
            new breadDetail { Name = "bread 2",Type = "bread", Description = "This is a Buttered Pulled Bread. <br>" +
                "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 23/2/2024 or 2/3/2024 (THURDAY)<br>" +
                "Price: RM250.00" },
            new breadDetail { Name = "bread 3",Type = "bread", Description = "This is a Strawberry Cheese Grain Bread <br>" +
                "Duration: 3 hours<br>" +
                "Time: 9.00am - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 23/2/2024 or 2/3/2024 (THURDAY)<br>" +
                "Price: RM250.00" },
            new breadDetail { Name = "bread 4",Type = "bread", Description = "This is a Roti Boy<br>" +
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 23/2/2024 or 2/3/2024 (THURDAY)<br>" +
                "Price: RM250.00" },
            new breadDetail { Name = "bread 5",Type = "bread", Description = "This is a Danish tree ring record bread<br>" +
                "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 25/1/2024 or 1/2/2024 (THURDAY)<br>" +
                "Price: RM260.00" },
            new breadDetail { Name = "bread 6",Type = "bread", Description = "This is a baguette<br>"  +
                "Duration: 3 hours<br>" +
                "Time: 5.00pm - 8.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 11/1/2024 or 18/1/2024 (THURDAY)<br>" +
                "Price: RM260.00" },
            new breadDetail { Name = "bread 7",Type = "bread", Description = "This is a Almond mille-feuille<br>"  +
                 "Duration: 3 hours<br>" +
                "Time: 1.00pm - 4.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 11/1/2024 or 18/1/2024 (THURDAY)<br>" +
                "Price: RM230.00" },
            new breadDetail { Name = "bread 8",Type = "bread", Description = "This is a Milky hand-shredded toast<br>" +
                 "Duration: 3 hours<br>" +
                "Time: 9.00am - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 11/1/2024 or 18/1/2024 (THURDAY)<br>" +
                "Price: RM230.00" },
            new breadDetail { Name = "bread 9",Type = "bread", Description = "This is a Garlic bread<br>" +
                 "Duration: 3 hours<br>" +
                "Time: 9.00am - 12.00pm<br>" +
                "Number of pax: 1 - 2 <br>" +
                "Date: 25/1/2024 or 1/2/2024 (THURDAY)<br>" +
                "Price: RM230.00" },
            
            // Add more bread details as needed
        };

        protected void Page_Load(object sender, EventArgs e)
        {
            // Bind the bread details to the image buttons
            BindbreadDetails();
        }

        protected void BindbreadDetails()
        {
            // Loop through each image button and set the command argument
            foreach (Control control in Page.Master.FindControl("ContentPlaceHolder1").Controls)
            {
                if (control is ImageButton)
                {
                    ImageButton imageButton = (ImageButton)control;

                    // Get the index of the bread detail in the list
                    int index = int.Parse(imageButton.ID.Replace("breadbtn", "")) - 1;

                    // Set the command argument to the index
                    imageButton.CommandArgument = index.ToString();
                    imageButton.Click += new ImageClickEventHandler(breadbtn1_Click);
                }
            }
        }

        protected void breadbtn1_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the index from the command argument
            int index = int.Parse(clickedButton.CommandArgument);

            // Get the bread detail based on the index
            breadDetail selectedbread = breadDetails[index];

            // Set the details in the modal content
            Control breadDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$breadDetailsContent");
            if (breadDetailsContent != null && breadDetailsContent is HtmlGenericControl)
            {
                ((HtmlGenericControl)breadDetailsContent).InnerHtml = $"<p>{selectedbread.Description}</p>";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }
    }
}
