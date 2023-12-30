using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using static Savor___Skill.Categories;
using System.Data.SqlClient;
using System.Diagnostics;
using static Savor___Skill.cookie;

namespace Savor___Skill
{
    public partial class cookie : System.Web.UI.Page
    {
        // Define a class to represent cookie details
        public class cookieDetail
        {
            public string CourseID { get; set; }
            public string Name { get; set; }
            public string Description { get; set; }
            public List<string> Dates { get; set; } = new List<string>();
            public string Time { get; set; }
            public List<string> Teacher { get; set; } = new List<string>();
            public decimal Price { get; set; }
            public cookieDetail()
            {
                Dates = new List<string>();
                Teacher = new List<string>();
            }
        }

        // List to store cookieDetail objects
        private List<cookieDetail> cookieDetails;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Initialize and bind cookie details only on the first page load
            if (!IsPostBack)
            {
                cookieDetails = GetcookieDetailsFromDatabase();
                //Step 2 -> Assign the content of cookieDetails into the session variable

                // Store cookieDetails in session
                Session["cookieDetails"] = cookieDetails;

                BindcookieDetails();
            }
        }
        private List<cookieDetail> GetcookieDetailsFromDatabase()
        {
            // Assuming you have a connection string in your web.config
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;

            // SQL query to join Course and Schedule tables and include the courseID
            string query = "SELECT Course.courseID, Course.foodName, Course.courseDescription, Course.coursePrice, " +
              "Schedule.courseDate, Schedule.courseTime, Schedule.courseTeacher " +
              "FROM Course " +
              "JOIN Schedule ON Course.courseID = Schedule.courseID " +  // Add space here
              "WHERE Course.category = 'Cookie'";

            // List to store cookieDetail objects
            List<cookieDetail> cookieDetails = new List<cookieDetail>();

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
                                cookieDetail cookieDetail;

                                // Check if the cookieDetail for the current CourseID already exists
                                if (cookieDetails.Any(c => c.CourseID == reader["courseID"].ToString()))
                                {
                                    // If it exists, reuse the existing cookieDetail
                                    cookieDetail = cookieDetails.First(c => c.CourseID == reader["courseID"].ToString());
                                }
                                else
                                {
                                    // If it doesn't exist, create a new cookieDetail
                                    cookieDetail = new cookieDetail
                                    {
                                        CourseID = reader["courseID"].ToString(),
                                        Name = reader["foodName"].ToString(),
                                        Description = reader["courseDescription"].ToString(),
                                        Time = reader["courseTime"].ToString(),
                                    
                                        Price = Convert.ToDecimal(reader["coursePrice"])
                                    };

                                    // Add the new cookieDetail to the list
                                    cookieDetails.Add(cookieDetail);
                                }

                                // Convert the date to the desired format
                                DateTime courseDate = Convert.ToDateTime(reader["courseDate"]);
                                string formattedDate = courseDate.ToString("dd/MM/yyyy");

                                // Add the formatted date to the list
                                cookieDetail.Dates.Add(formattedDate);

                                // Add the teacher to the list
                                cookieDetail.Teacher.Add(reader["courseTeacher"].ToString());

                                // Print debug information
                                Debug.WriteLine($"Retrieved CourseID from database: {cookieDetail.CourseID}");
                                Debug.WriteLine($"Formatted Date: {formattedDate}");
                                Debug.WriteLine($"Dates list count: {cookieDetail.Dates.Count}");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the exception details for troubleshooting
                System.Diagnostics.Debug.WriteLine($"Error in GetcookieDetailsFromDatabase: {ex.Message}");
            }

            return cookieDetails;
        }
        //   private List<CakeDetail> GetCakeDetailsFromSession()
        //    {
        // Retrieve cakeDetails from session
        //       return Session["CakeDetails"] as List<CakeDetail>;  
        //    }
        protected void BindcookieDetails()
        {

            // Display the cookie details in your web form as needed
            DisplaycookieDetails(cookieDetails);
        }
        private void DisplaycookieDetails(List<cookieDetail> cookieDetails)
        {
            
            for (int i = 0; i < cookieDetails.Count; i++)
            {
                // Construct the ID of the ImageButton dynamically
                string imageButtonID = "cookiebtn" + (i + 1).ToString();

                // Find the ImageButton using FindControl
                ContentPlaceHolder container = Page.Master.FindControl("ContentPlaceHolder1") as ContentPlaceHolder;
                if (container != null)
                {
                    ImageButton imageButton = container.FindControl(imageButtonID) as ImageButton;


                    if (imageButton != null)
                    {
                        // Set the command argument to the CourseID
                        imageButton.CommandArgument = cookieDetails[i].CourseID;

                        // Wire up the event handler
                        imageButton.Click += new ImageClickEventHandler(cookiebtn_Click);

                        Debug.WriteLine($"Database CourseID: {cookieDetails[i].CourseID}, Button CourseID: {imageButton.CommandArgument}");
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

        private void DisplaycookieDetails(cookieDetail selectedcookie)
        {
            // Set the details in the modal content
            Control cookieDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$cookieDetailsContent");
            if (cookieDetailsContent != null && cookieDetailsContent is HtmlGenericControl)
            {
                // Join the list of dates into a comma-separated string
                string dates = string.Join(" or ", selectedcookie.Dates);
                string Teachers = string.Join(" or ", selectedcookie.Teacher);

                ((HtmlGenericControl)cookieDetailsContent).InnerHtml =
                    $"<p>{selectedcookie.Name}</p>" +
                    $"<p>{selectedcookie.Description}</p>" +
                    $"<p>Dates: {dates}</p>" +  // Display all dates
                    $"<p>Time: {selectedcookie.Time}</p>" +
                    $"<p>Teacher: {Teachers}</p>" +
                    $"<p>Price: {selectedcookie.Price}</p>" +
                    $"<button type= 'button' class='booking_button' onclick='redirectToBookingPage()'> Register now</button> ";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }


        protected void cookiebtn_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the CourseID from the command argument
            string courseID = clickedButton.CommandArgument;

            // Retrieve cookieDetails from session
            List<cookieDetail> cookieDetails = Session["cookieDetails"] as List<cookieDetail>;

            if (cookieDetails != null)
            {
                // Print debug information
                Debug.WriteLine($"cookieDetails count in session: {cookieDetails.Count}");

                // Print the CourseID being searched
                Debug.WriteLine($"Searching for CourseID: {courseID}");

                // Find the corresponding cookie details using LINQ
                cookieDetail selectedcookie = cookieDetails.Find(cookie => cookie.CourseID == courseID);

                if (selectedcookie != null)
                {
                    // Display the cookie details
                    DisplaycookieDetails(selectedcookie);
                }
                else
                {
                    // Display an alert message using JavaScript
                    Debug.WriteLine($"cookie not found for CourseID: {courseID}");

                    // Display an alert message using JavaScript
                    ScriptManager.RegisterStartupScript(this, GetType(), "cookieNotFoundAlert", "alert('cookie not found. Please try again.');", true);
                }
            }
            else
            {
                // Debug statement to check if cookieDetails is null
                Debug.WriteLine("cookieDetails is null in session");

                // Handle the case where cookieDetails is null
                // (e.g., display an error message or take appropriate action)
                ScriptManager.RegisterStartupScript(this, GetType(), "cookieNotFoundAlert", "alert('cookie not found.');", true);
            }
        }
    }
}