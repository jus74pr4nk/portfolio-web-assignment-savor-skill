using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Web.UI.HtmlControls;
using static Savor___Skill.bread;
using static Savor___Skill.Categories;
using System.Data.SqlClient;
using System.Diagnostics;

namespace Savor___Skill
{
    public partial class bread : System.Web.UI.Page
    {
        // Define a class to represent bread details
        public class breadDetail
        {
            public string CourseID { get; set; }
            public string Name { get; set; }
            public string Description { get; set; }
            public List<string> Dates { get; set; } = new List<string>();
            public string Time { get; set; }
            public List<string> Teacher { get; set; } = new List<string>();
            public decimal Price { get; set; }
            public breadDetail()
            {
                Dates = new List<string>();
                Teacher = new List<string>();
            }
        }

        // List to store breadDetail objects
        private List<breadDetail> breadDetails;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Initialize and bind bread details only on the first page load
            if (!IsPostBack)
            {
                breadDetails = GetbreadDetailsFromDatabase();
                //Step 2 -> Assign the content of breadDetails into the session variable

                // Store breadDetails in session
                Session["breadDetails"] = breadDetails;

                Bindbreadetails();
            }
        }
        private List<breadDetail> GetbreadDetailsFromDatabase()
        {
            // Assuming you have a connection string in your web.config
            string connectionString = System.Configuration.ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;

            // SQL query to join Course and Schedule tables and include the courseID
            string query = "SELECT Course.courseID, Course.foodName, Course.courseDescription, Course.coursePrice, " +
             "Schedule.courseDate, Schedule.courseTime, Schedule.courseTeacher " +
             "FROM Course " +
             "JOIN Schedule ON Course.courseID = Schedule.courseID " +  // Add space here
             "WHERE Course.category = 'Bread'";

            // List to store breadDetail objects
            List<breadDetail> breadDetails = new List<breadDetail>();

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
                                breadDetail breadDetail;

                                // Check if the breadDetail for the current CourseID already exists
                                if (breadDetails.Any(c => c.CourseID == reader["courseID"].ToString()))
                                {
                                    // If it exists, reuse the existing breadDetail
                                    breadDetail = breadDetails.First(c => c.CourseID == reader["courseID"].ToString());
                                }
                                else
                                {
                                    // If it doesn't exist, create a new breadDetail
                                    breadDetail = new breadDetail
                                    {
                                        CourseID = reader["courseID"].ToString(),
                                        Name = reader["foodName"].ToString(),
                                        Description = reader["courseDescription"].ToString(),
                                        Time = reader["courseTime"].ToString(),
                                        
                                        Price = Convert.ToDecimal(reader["coursePrice"])
                                    };

                                    // Add the new breadDetail to the list
                                    breadDetails.Add(breadDetail);
                                }

                                // Convert the date to the desired format
                                DateTime courseDate = Convert.ToDateTime(reader["courseDate"]);
                                string formattedDate = courseDate.ToString("dd/MM/yyyy");

                                // Add the formatted date to the list
                                breadDetail.Dates.Add(formattedDate);

                                // Add the teacher to the list
                                breadDetail.Teacher.Add(reader["courseTeacher"].ToString());

                                // Print debug information
                                Debug.WriteLine($"Retrieved CourseID from database: {breadDetail.CourseID}");
                                Debug.WriteLine($"Formatted Date: {formattedDate}");
                                Debug.WriteLine($"Dates list count: {breadDetail.Dates.Count}");
                            }
                        }
                    }
                }
            }
            catch (Exception ex)
            {
                // Log the exception details for troubleshooting
                System.Diagnostics.Debug.WriteLine($"Error in GetbreadDetailsFromDatabase: {ex.Message}");
            }

            return breadDetails;
        }
        //   private List<CakeDetail> GetCakeDetailsFromSession()
        //    {
        // Retrieve cakeDetails from session
        //       return Session["CakeDetails"] as List<CakeDetail>;  
        //    }
        protected void Bindbreadetails()
        {
         // Display the bread details in your web form as needed
            DisplaybreadDetails(breadDetails);
        }
        private void DisplaybreadDetails(List<breadDetail> breadDetails)
        {
            for (int i = 0; i < breadDetails.Count; i++)
            {
                // Construct the ID of the ImageButton dynamically
                string imageButtonID = "breadbtn" + (i + 1).ToString();

                // Find the ImageButton using FindControl
                ContentPlaceHolder container = Page.Master.FindControl("ContentPlaceHolder1") as ContentPlaceHolder;
                if (container != null)
                {
                    ImageButton imageButton = container.FindControl(imageButtonID) as ImageButton;


                    if (imageButton != null)
                    {
                        // Set the command argument to the CourseID
                        imageButton.CommandArgument = breadDetails[i].CourseID;

                        // Wire up the event handler
                        imageButton.Click += new ImageClickEventHandler(breadbtn_Click);

                        Debug.WriteLine($"Database CourseID: {breadDetails[i].CourseID}, Button CourseID: {imageButton.CommandArgument}");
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

        private void DisplaybreadDetails(breadDetail selectedbread)
        {
            // Set the details in the modal content
            Control breadDetailsContent = Page.Master.FindControl("ContentPlaceHolder1$breadDetailsContent");
            if (breadDetailsContent != null && breadDetailsContent is HtmlGenericControl)
            {
                // Join the list of dates into a comma-separated string
                string dates = string.Join(" or ", selectedbread.Dates);
                string Teachers = string.Join(" or ", selectedbread.Teacher);

                ((HtmlGenericControl)breadDetailsContent).InnerHtml =
                    $"<p>{selectedbread.Name}</p>" +
                    $"<p>{selectedbread.Description}</p>" +
                    $"<p>Dates: {dates}</p>" +  // Display all dates
                    $"<p>Time: {selectedbread.Time}</p>" +
                    $"<p>Teacher: {Teachers}</p>" +
                    $"<p>Price: {selectedbread.Price}</p>" +
                    $"<button type= 'button' class='booking_button' onclick='redirectToBookingPage()'> Register now</button> ";
            }

            // Show the modal
            ScriptManager.RegisterStartupScript(this, GetType(), "ShowDetailsModal", "showDetails();", true);
        }


        protected void breadbtn_Click(object sender, ImageClickEventArgs e)
        {
            // Get the clicked image button
            ImageButton clickedButton = (ImageButton)sender;

            // Get the CourseID from the command argument
            string courseID = clickedButton.CommandArgument;

            // Retrieve breadDetails from session
            List<breadDetail> breadDetails = Session["breadDetails"] as List<breadDetail>;

            if (breadDetails != null)
            {
                // Print debug information
                Debug.WriteLine($"breadDetails count in session: {breadDetails.Count}");

                // Print the CourseID being searched
                Debug.WriteLine($"Searching for CourseID: {courseID}");

                // Find the corresponding bread details using LINQ
                breadDetail selectedbread = breadDetails.Find(bread => bread.CourseID == courseID);

                if (selectedbread != null)
                {
                    // Display the bread details
                    DisplaybreadDetails(selectedbread);
                }
                else
                {
                    // Display an alert message using JavaScript
                    Debug.WriteLine($"bread not found for CourseID: {courseID}");

                    // Display an alert message using JavaScript
                    ScriptManager.RegisterStartupScript(this, GetType(), "breadNotFoundAlert", "alert('bread not found. Please try again.');", true);
                }
            }
            else
            {
                // Debug statement to check if breadDetails is null
                Debug.WriteLine("breadDetails is null in session");

                // Handle the case where breadDetails is null
                // (e.g., display an error message or take appropriate action)
                ScriptManager.RegisterStartupScript(this, GetType(), "breadNotFoundAlert", "alert('bread not found.');", true);
            }
        }
    }
}
