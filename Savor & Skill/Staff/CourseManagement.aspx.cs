using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.Staff
{
    public partial class CourseManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnAddCourse_Click(object sender, EventArgs e)
        {
            string title = txtTitle.Text;
            string description = txtDescription.Text;
            double price = 0.00f;
            price = Convert.ToDouble(txtPrice.Text);
            string foodName = txtFoodName.Text;
            string category = ddlCategory.SelectedItem.Value.ToString();
            string ingredient = txtIngredient.Text.Replace("\r\n", "<br>");
            string recipe = txtRecipe.Text.Replace("\r\n", "<br>");

            if (ddlCategory.SelectedIndex == 0)
            {
                lblCategorySign.Visible = true;
                lblCategoryErrMsg.Visible = true;
            }
            else
            {
                lblCategorySign.Visible = false;
                lblCategoryErrMsg.Visible = false;
                SqlConnection conn;
                string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                //"SAVORSKILLDB";
                conn = new SqlConnection(strCon);
                conn.Open();

                string strRetrieve = "SELECT TOP 1 courseID FROM Course ORDER BY courseID DESC;";
                SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
                string lastID = Convert.ToString(sqlCmd.ExecuteScalar());

                string retrieveNum = "";
                string idStart = "";
                int num = 0;
                string newID = "";

                if (lastID.Length == 0)
                {
                    retrieveNum = "0";
                }
                else
                {
                    for (int i = 0; i < lastID.Length; i++)
                    {
                        if (!(lastID[i] == 'C'))
                        {
                            retrieveNum += lastID[i];
                        }
                    }
                }

                num = Convert.ToInt32(retrieveNum);
                num += 1;
                retrieveNum = Convert.ToString(num);
                int length = retrieveNum.Length;

                if (length == 1)
                {
                    idStart = "C000";
                }
                else if (length == 2)
                {
                    idStart = "C00";
                }
                else if (length == 3)
                {
                    idStart = "C0";
                }
                else
                {
                    idStart = "C";
                }

                newID = idStart + num;

                //Food ID
                strRetrieve = "SELECT TOP 1 foodID FROM Course ORDER BY foodID DESC;";
                sqlCmd = new SqlCommand(strRetrieve, conn);
                string foodLastID = Convert.ToString(sqlCmd.ExecuteScalar());

                string foodIDNum = "";
                string foodIDStart = "";
                int foodNum = 0;
                string foodNewID = "";

                if (foodLastID.Length == 0)
                {
                    foodIDNum = "0";
                }
                else
                {
                    for (int i = 0; i < foodLastID.Length; i++)
                    {
                        if (!(foodLastID[i] == 'F'))
                        {
                            foodIDNum += foodLastID[i];
                        }
                    }
                }

                foodNum = Convert.ToInt32(foodIDNum);
                foodNum += 1;
                foodIDNum = Convert.ToString(foodNum);
                int foodIDLength = foodIDNum.Length;

                if (foodIDLength == 1)
                {
                    foodIDStart = "F000";
                }
                else if (foodIDLength == 2)
                {
                    foodIDStart = "F00";
                }
                else if (foodIDLength == 3)
                {
                    foodIDStart = "F0";
                }
                else
                {
                    foodIDStart = "F";
                }

                foodNewID = foodIDStart + foodNum;

                string strInsert = "INSERT INTO Course VALUES (@courseID, @courseTitle, @courseDescription, @Price, @foodID, @foodName, @Category, @Ingredient, @Recipe, @Status);";
                sqlCmd = new SqlCommand(strInsert, conn);
                sqlCmd.Parameters.AddWithValue("@courseID", newID);
                sqlCmd.Parameters.AddWithValue("@courseTitle", title);
                sqlCmd.Parameters.AddWithValue("@courseDescription", description);
                sqlCmd.Parameters.AddWithValue("@Price", price);
                sqlCmd.Parameters.AddWithValue("@foodID", foodNewID);
                sqlCmd.Parameters.AddWithValue("@foodName", foodName);
                sqlCmd.Parameters.AddWithValue("@Category", category);
                sqlCmd.Parameters.AddWithValue("@Ingredient", ingredient);
                sqlCmd.Parameters.AddWithValue("@Recipe", recipe);
                sqlCmd.Parameters.AddWithValue("@Status", "Available");
                int result = Convert.ToInt32(sqlCmd.ExecuteNonQuery());

                if (result == 1)
                {
                    lblAddCourseStatus.Text = "New course added";
                }
                else
                {
                    lblAddCourseStatus.Text = "Fail to add new course";
                }

                conn.Close();
            }
        }

        protected void btnCourseList_Click(object sender, EventArgs e)
        {
            
        }

        protected void btnChangeStatus_Click(object sender, EventArgs e)
        {
            if(dvCourseDetail.Rows.Count == 0)
            {
                lblChangeStatus.Text = "Please select a course.";
            }
            else
            {
                SqlConnection conn;
                string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                //"SAVORSKILLDB";
                conn = new SqlConnection(strCon);
                conn.Open();

                string status;
                //Get course ID
                string courseID = gvCourseList.SelectedValue.ToString();

                //Retrieve the current status
                string strRetrieve = "SELECT status FROM Course WHERE courseID = @courseID;";
                SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
                sqlCmd.Parameters.AddWithValue("@courseID", courseID);
                status = sqlCmd.ExecuteScalar().ToString();

                if (status.Equals("Available"))
                {
                    status = "Not Available";
                }
                else
                {
                    status = "Available";
                }

                //Update the corresponding course's status in the table
                string strUpdate = "UPDATE Course SET status = @status WHERE courseID = @courseID;";
                sqlCmd = new SqlCommand(strUpdate, conn);
                sqlCmd.Parameters.AddWithValue("@status", status);
                sqlCmd.Parameters.AddWithValue("@courseID", courseID);
                int result = sqlCmd.ExecuteNonQuery();

                if (result == 1)
                {
                    lblChangeStatus.Text = "Status changed successfuuly.";
                    //Refresh list
                    this.gvCourseList.DataBind();
                    this.dvCourseDetail.DataBind();
                }
                else
                {
                    lblChangeStatus.Text = "Fail to change the status.";
                }
            }
        }
    }
}