using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;
using static Savor___Skill.Categories;


namespace Savor___Skill
{
    public partial class maindish : System.Web.UI.Page
    {
        // Define a class to represent dessert details
        public class maindishDetail
        {
            public string CourseID { get; set; }
            public string Name { get; set; }
            public string Description { get; set; }
            public List<string> Dates { get; set; } = new List<string>();
            public string Time { get; set; }
            public List<string> Teacher { get; set; } = new List<string>();
            public decimal Price { get; set; }
            public maindishDetail()
            {
                Dates = new List<string>();
                Teacher = new List<string>();
            }
        }

        // List to store maindishDetail objects
        private List<maindishDetail> maindishDetails;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Initialize and bind maindish details only on the first page load
            if (!IsPostBack)
            {
                maindishDetails = GetmaindishDetailsFromDatabase();
                //Step 2 -> Assign the content of maindishDetails into the session variable

                // Store maindishDetails in session
                Session["maindishDetails"] = maindishDetails;

                BindmaindishDetails();
            }
        }
        private List<maindishDetail> GetmaindishDetailsFromDatabase()
        {
            // Assuming you have a connection string in your web.config
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;

            // SQL query to join Course and Schedule tables and include the courseID
            string query = "SELECT Course.courseID, Course.foodName, Course.courseDescription, Course.coursePrice, " +
               "Schedule.courseDate, Schedule.courseTime, Schedule.courseTeacher " +
               "FROM Course " +
               "JOIN Schedule ON Course.courseID = Schedule.courseID " +  // Add space here
               "WHERE Course.category = 'Main Dish'";


            // List to store maindishDetail objects
            List<maindishDetail> maindishDetails = new List<maindishDetail>();

            try
            {
                using (SqlConnection connection = new SqlConnection(connectionString))
                {
                    using (SqlCommand command = new SqlCommand(query, connection))
                    {
                        connection.Open();

                        using (SqlDataReader reader = command.ExecuteReader())
                        {
                            while (reader.Read())
                            {
                                maindishDetail maindishDetail;

                                // Check if the maindishDetail for the current CourseID already exists
                                if (maindishDetails.Any(c => c.CourseID == reader["courseID"].ToString()))
                                {
                                    // If it exists, reuse the existing maindishDetail
                                    maindishDetail = maindishDetails.First(c => c.CourseID == reader["courseID"].ToString());
                                }
                                else
                                {
                                    // If it doesn't exist, create a new maindishDetail
                                    maindishDetail = new maindishDetail
                                    {
                                        CourseID = reader["courseID"].ToString(),
                                        Name = reader["foodName"].ToString(),
                                        Description = reader["courseDescription"].ToString(),
                                        Time = reader["courseTime"].ToString(),
                                 
                                        Price = Convert.ToDecimal(reader["coursePrice"])
                                    };

                                    // Add the new maindishDetail to the list
                                    maindishDetails.Add(maindishDetail);
                                }

                                // Convert the date to the desired format
                                DateTime courseDate = Convert.ToDateTime(reader["courseDate"]);
                                string formattedDate = courseDate.ToString("dd/MM/yyyy");

                                // Add the formatted date to the list
                                maindishDetail.Dates.Add(formattedDate);

                                // Add the teacher to the list
                                maindishDetail.Teacher.Add(reader["courseTeacher"].ToString());

                                // Print debug information
                                Debug.WriteLine($"Retrieved CourseID from database: {maindishDetail.CourseID}");
                                Debug.WriteLine($"Formatted Date: {formattedDate}");
                                Debug.WriteLine($"Dates list count: {maindishDetail.Dates.Count}");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the exception details for troubleshooting
                System.Diagnostics.Debug.WriteLine($"Error in GetmaindishDetailsFromDatabase: {ex.Message}");
            }

            return maindishDetails;
        }
        //   private List<CakeDetail> GetCakeDetailsFromSession()
        //    {
        // Retrieve cakeDetails from session
        //       return Session["CakeDetails"] as List<CakeDetail>;  
        //    }
        protected void BindmaindishDetails()
        {

            // Display the maindish details in your web form as needed
            DisplaymaindishDetails(maindishDetails);
        }
        private void DisplaymaindishDetails(List<maindishDetail> maindishDetails)
        {
            // Assuming you have ImageButtons with IDs like maindishbtn1
            for (int i = 0; i < maindishDetails.Count; i++)
            {
                // Construct the ID of the ImageButton dynamically
                string imageButtonID = "maindishbtn" + (i + 1).ToString();

                // Find the ImageButton using FindControl
                ContentPlaceHolder container = Page.Master.FindControl("ContentPlaceHolder1") as ContentPlaceHolder;
                if (container != null)
                {
                    ImageButton imageButton = container.FindControl(imageButtonID) as ImageButton;


                    if (imageButton != null)
                    {
                        // Set the command argument to the CourseID
                        imageButton.CommandArgument = maindishDetails[i].CourseID;

                        // Wire up the event handler
                        imageButton.Click += new ImageClickEventHandler(maindishbtn_Click);

                        Debug.WriteLine($"Database CourseID: {maindishDetails[i].CourseID}, Button CourseID: {imageButton.CommandArgument}");
                    }
                    else
                    {
                        Debug.WriteLine($"ImageButton with ID {imageButtonID} was not found.");
                    }
                }
                else
                {
                    Debug.WriteLine($"Container with ID ContentPlaceHolder1 was not found in the master page.");
                }
            }
        }

        private void DisplaymaindishDetails(maindishDetail selectedmaindish)
        {
            // Set the details in the modal content
            Control maindishDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$maindishDetailsContent");
            if (maindishDetailsContent != null && maindishDetailsContent is HtmlGenericControl)
            {
                // Join the list of dates into a comma-separated string
                string dates = string.Join(" or ", selectedmaindish.Dates);
                string Teachers = string.Join(" or ", selectedmaindish.Teacher);

                ((HtmlGenericControl)maindishDetailsContent).InnerHtml =
                    $"<p>{selectedmaindish.Name}</p>" +
                    $"<p>{selectedmaindish.Description}</p>" +
                    $"<p>Dates: {dates}</p>" +  // Display all dates
                    $"<p>Time: {selectedmaindish.Time}</p>" +
                    $"<p>Teacher: {Teachers}</p>" +
                    $"<p>Price: {selectedmaindish.Price}</p>" +
                    $"<button type= 'button' class='booking_button' onclick='redirectToBookingPage()'> Register now</button> ";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }


        protected void maindishbtn_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the CourseID from the command argument
            string courseID = clickedButton.CommandArgument;

            // Retrieve maindishDetails from session
            List<maindishDetail> maindishDetails = Session["maindishDetails"] as List<maindishDetail>;

            if (maindishDetails != null)
            {
                // Print debug information
                Debug.WriteLine($"CakeDetails count in session: {maindishDetails.Count}");

                // Print the CourseID being searched
                Debug.WriteLine($"Searching for CourseID: {courseID}");

                // Find the corresponding maindish details using LINQ
                maindishDetail selectedmaindish = maindishDetails.Find(maindish => maindish.CourseID == courseID);

                if (selectedmaindish != null)
                {
                    // Display the maindish details
                    DisplaymaindishDetails(selectedmaindish);
                }
                else
                {
                    // Display an alert message using JavaScript
                    Debug.WriteLine($"maindish not found for CourseID: {courseID}");

                    // Display an alert message using JavaScript
                    ScriptManager.RegisterStartupScript(this, GetType(), "maindishNotFoundAlert", "alert('maindish not found. Please try again.');", true);
                }
            }
            else
            {
                // Debug statement to check if maindishDetails is null
                Debug.WriteLine("maindishDetails is null in session");

                // Handle the case where maindishDetails is null
                // (e.g., display an error message or take appropriate action)
                ScriptManager.RegisterStartupScript(this, GetType(), "maindishNotFoundAlert", "alert('maindish not found.');", true);
            }
        }
    }
}