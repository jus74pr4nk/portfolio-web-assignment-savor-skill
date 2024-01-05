using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Diagnostics;
using System.Linq;
using System.Web.UI;
using System.Web.UI.HtmlControls;
using System.Web.UI.WebControls;

namespace Savor___Skill
{
    public partial class Course : System.Web.UI.Page
    {

        public class CourseInfo
        {
            public string CourseID { get; set; }
            public string CourseTitle { get; set; }
            public string CourseDescription { get; set; }
            public List<string> CourseDates { get; set; } = new List<string>();
            public string CourseTime { get; set; }
            public string CourseTeacher { get; set; }
            public string FoodName { get; set; }
            public string Category { get; set; }
            public string Ingredient { get; set; }
            public string Recipe { get; set; }
            public string CourseDate { get; set; } // Add this line

            public CourseInfo()
            {
                CourseDates = new List<string>();
            }
        }

    protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                // Retrieve authenticated user's profile information from Profile table
                SqlConnection conn;
                string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                conn = new SqlConnection(strCon);
                conn.Open();

                // 1) Retrieve custID
                string userName = Page.User.Identity.Name; // Current user login name
                string strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
                SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
                sqlCmd.Parameters.AddWithValue("@UserName", userName);
                string custID = Convert.ToString(sqlCmd.ExecuteScalar());

                // Output custID to the Output window
                System.Diagnostics.Debug.WriteLine($"custID: {custID}");

                // 2) Retrieve the enrolled courses for the user
                string courseQuery = @"
                SELECT
                    Course.courseID,
                    Course.courseTitle,
                    Course.courseDescription,
                    CONVERT(VARCHAR, Schedule.courseDate, 103) AS courseDate,
                    Schedule.courseTime,
                    Schedule.courseTeacher,
                    Course.foodName,
                    Course.category,
                    Course.ingredient,
                    Course.recipe
                FROM
                    Registration
                JOIN
                    Schedule ON Registration.scheduleID = Schedule.scheduleID
                JOIN
                    Course ON Schedule.courseID = Course.courseID
                WHERE
                    Registration.custID = @custID;
            ";

                List<CourseInfo> courses = new List<CourseInfo>();

                using (SqlCommand command = new SqlCommand(courseQuery, conn))
                {
                    command.Parameters.AddWithValue("@custID", custID);

                    // Use a DataReader to retrieve the results
                    using (SqlDataReader reader = command.ExecuteReader())
                    {
                        while (reader.Read())
                        {
                            // Create a CourseInfo object and populate it with data from the reader
                           
                            CourseInfo course = new CourseInfo
                            {
                                // Assuming courseID is stored as varchar in the database
                                CourseID = reader["courseID"].ToString(),
                                CourseTitle = reader["courseTitle"].ToString(),
                                CourseDescription = reader["courseDescription"].ToString(),
                                CourseTime = reader["courseTime"].ToString(),
                                CourseTeacher = reader["courseTeacher"].ToString(),
                                FoodName = reader["foodName"].ToString(),
                                Category = reader["category"].ToString(),
                                Ingredient = reader["ingredient"].ToString(),
                                Recipe = reader["recipe"].ToString(),
                                CourseDate = reader["courseDate"].ToString() 
                            };


                            // Check if the course already exists in the list
                            CourseInfo existingCourse = courses.FirstOrDefault(c => c.CourseID == course.CourseID);

                            if (existingCourse != null)
                            {
                                // Course already exists, add the date to its list
                                existingCourse.CourseDates.Add(course.CourseDate);
                            }
                            else
                            {
                                // Add the course to the list
                                course.CourseDates.Add(course.CourseDate);
                                courses.Add(course);
                            }

                            Debug.WriteLine($"Retrieved CourseID from database: {course.CourseID}");
                        }

                    }
                }

                // Save the courses list in a session variable
                Session["EnrolledCourses"] = courses;



                // Output courses to the Output window for debugging
                foreach (var course in courses)
                {
                    System.Diagnostics.Debug.WriteLine($"CourseID: {course.CourseID},foodname:{course.FoodName}, CourseTitle: {course.CourseTitle}, recipe: {course.Recipe}, CourseDate: {course.CourseDates}, CourseTime: {course.CourseTime}, CourseTeacher: {course.CourseTeacher}");
                }

                conn.Close();
            }
            // Retrieve enrolled courses from session
            List<CourseInfo> coursesnum = Session["EnrolledCourses"] as List<CourseInfo>;

            // Check if courses is not null
            if (coursesnum != null && coursesnum.Count > 0)
            {
                int coursesPerRow = 3; // Set the desired number of courses per row
                CreateCourseTable(coursesnum, coursesPerRow);
            }
            else
            {
                lblempty.Text = "<b>Oops! You haven't Enroll in any course yet, Please have an look to our catogory.</b> ";
            }
        }


        // Class to represent course information
       


        private void CreateCourseTable(List<CourseInfo> courses, int coursesPerRow)
        {
            int courseCount = courses.Count;

            for (int i = 0; i < courseCount; i += coursesPerRow)
            {
                // Create a table row dynamically
                HtmlTableRow row = new HtmlTableRow();

                // Loop through courses and create cells
                for (int j = 0; j < coursesPerRow && i + j < courseCount; j++)
                {
                    CourseInfo course = courses[i + j];
                    HtmlTableCell cell = CreateCourseCell(course);
                    row.Cells.Add(cell);
                }

                // Add the row to the HtmlTable
                courseTable.Rows.Add(row);
            }
        }

        private HtmlTableCell CreateCourseCell(CourseInfo course)
        {
            // Dynamically generate the image URL based on the CourseTitle
            string imageUrl = $"~/recipe/{course.Category.ToLower()}/{course.CourseTitle.ToLower()}.jpg";

            // Create an ImageButton for each course
            ImageButton imageButton = new ImageButton
            {
                ImageUrl = imageUrl,
                Width = 333,
                Height = 280,
                // Set the CommandName and CommandArgument properties to identify the clicked course
                CommandName = "ShowDetails",
                CommandArgument = course.CourseID
            };

            // Wire up the Click event to handle the details display
            imageButton.Click += CourseImageButton_Click;


            // Create a div for the course cell
            HtmlGenericControl courseDiv = new HtmlGenericControl("div");
            courseDiv.Attributes["class"] = "course-container";

            // Create a div for the food name
            HtmlGenericControl foodNameDiv = new HtmlGenericControl("div");
            foodNameDiv.Attributes["class"] = "food-name";
            foodNameDiv.InnerText = course.FoodName;

            // Add the imageButton and foodNameDiv to the courseDiv
            courseDiv.Controls.Add(imageButton);
            courseDiv.Controls.Add(foodNameDiv);

            // Add styling for the course item
            courseDiv.Attributes["class"] = "course-item coursebody";

            // Create a table cell and add the courseDiv to it
            HtmlTableCell cell = new HtmlTableCell();
            cell.Controls.Add(courseDiv);

            return cell;
        }

        // Handle the ImageButton click event
        protected void CourseImageButton_Click(object sender, ImageClickEventArgs e)
        {
            // Retrieve the courseID from the CommandArgument
            string courseID = (sender as ImageButton)?.CommandArgument;

            // Retrieve the enrolled courses from session
            List<CourseInfo> courses = Session["EnrolledCourses"] as List<CourseInfo>;

            // Find the selected courses by courseID
            List<CourseInfo> selectedCourses = courses?.Where(course => course.CourseID == courseID).ToList();

            // Store the selected courses in session for Recipe.aspx to retrieve
            Session["SelectedCourses"] = selectedCourses;

            // Redirect to Recipe.aspx
            Response.Redirect("~/Recipe.aspx");
        }
    }
}