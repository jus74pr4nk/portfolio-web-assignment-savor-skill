using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.MyProfile
{
    public partial class EditProfile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //Retrieve authenticated user's profile information from Profile table
                SqlConnection conn;
                string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
                //"SAVORSKILLDB";
                conn = new SqlConnection(strCon);
                conn.Open();

                //1) Retrieve custID
                string userName = Page.User.Identity.Name;//Current user login name
                string strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
                SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
                sqlCmd.Parameters.AddWithValue("@UserName", userName);
                string custID = Convert.ToString(sqlCmd.ExecuteScalar());

                //2) Retrieve the row
                string userProfileStatement = "SELECT custName, custDOB, joinDate, noLessonReg, custAddress, custContact FROM Profile WHERE custID = @custID;";
                SqlCommand userProfileInfo = new SqlCommand(userProfileStatement, conn);
                userProfileInfo.Parameters.AddWithValue("custID", custID);
                SqlDataReader userInfoReader = userProfileInfo.ExecuteReader();

                //3) Write to the controls
                while (userInfoReader.Read())
                {
                    txtName.Text = userInfoReader["custName"].ToString();

                    DateTime DOB = new DateTime();
                    DOB = Convert.ToDateTime(userInfoReader["custDOB"].ToString());
                    cldDOB.SelectedDate = DOB;
                    lblSelectDOB.Text = DOB.ToShortDateString();

                    txtAddress.Text = userInfoReader["custAddress"].ToString();
                    txtContact.Text = userInfoReader["custContact"].ToString();
                }

                conn.Close();

            }
        }

        protected void btnSubmit_Click(object sender, EventArgs e)
        {
            //Read the new input
            string newName = txtName.Text;
            DateTime date = cldDOB.SelectedDate;
            string newDateStr = date.ToShortDateString();
            string newAddress = txtAddress.Text;
            string newContact = txtContact.Text;

            //Retrieve authenticated user's profile information from Profile table
            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
            //"SAVORSKILLDB";
            conn = new SqlConnection(strCon);
            conn.Open();

            //1) Retrieve custID
            string userName = Page.User.Identity.Name;//Current user login name
            string strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
            SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            sqlCmd.Parameters.AddWithValue("@UserName", userName);
            string custID = Convert.ToString(sqlCmd.ExecuteScalar());

            //2) Update statement
            string updateStatement = "UPDATE Profile SET custName = @custName, custDOB = @custDOB, custAddress = @custAddress, custContact = @custContact WHERE custID = @custID;";
            SqlCommand updateCommand = new SqlCommand(updateStatement, conn);
            updateCommand.Parameters.AddWithValue("@custName", newName);
            updateCommand.Parameters.AddWithValue("@custDOB", Convert.ToDateTime(newDateStr));
            updateCommand.Parameters.AddWithValue("@custAddress", newAddress);
            updateCommand.Parameters.AddWithValue("@custContact", newContact);
            updateCommand.Parameters.AddWithValue("@custID", custID);
            int result = Convert.ToInt32(updateCommand.ExecuteNonQuery());

            if(result == 1)
            {
                string msg = "Success";
            }else
            {
                string msg = "Fail";
            }

            conn.Close();

            Response.Redirect("~/Profile.aspx");
        }

        protected void cldDOB_SelectionChanged(object sender, EventArgs e)
        {
            checkAllInput();
        }

        protected void txtName_TextChanged(object sender, EventArgs e)
        {
            checkAllInput();
        }

        private Boolean checkName()
        {
            string name = txtName.Text.Trim();

            if (name.Length < 1)
            { //If no input
                btnSubmit.Enabled = false;
                return false;
            }
            else
            { //Valid Name
                return true;
            }
        }
        private Boolean checkDOB()
        {
            lblSelectDOB.Text = cldDOB.SelectedDate.ToShortDateString();

            //Check date
            if (lblSelectDOB.Text.Length < 1)
            { //No date selected
                lblDOBErrMsg.Visible = true;
                btnSubmit.Enabled = false;
                return false;
            }
            else
            { //Date selected
                //Check if date selected is greater than today's date
                if (cldDOB.SelectedDate > DateTime.Now.Date)
                {
                    //Greater / Incorrect
                    lblDOBErrMsg.Visible = true;
                    btnSubmit.Enabled = false;
                    return false;
                }
                else
                {  //Lesser or equal / Correct
                    lblDOBErrMsg.Visible = false;
                    return true;
                }
            }
        }
        private Boolean checkContact()
        {
            string contact_str = txtContact.Text.Trim();
            if (contact_str.Length < 10 || contact_str.Length > 11)
            { //Incorrect contact num length
                btnSubmit.Enabled = false;
                return false;
            }
            else
            { //Correct contact num length

                //Check whether consist of input rather than 0-9
                for (int i = 0; i < contact_str.Length; i++)
                {
                    char c = contact_str[i];
                    int j = (int)Convert.ToChar(c);

                    if (j < 48 || j > 57)
                    { //Not 0-9
                        btnSubmit.Enabled = false;
                        return false;
                    }
                }
                return true;
            }
        }

        private Boolean checkAddress()
        {
            string address = txtAddress.Text.Trim();

            if (address.Length < 1)
            { //No address enter
                btnSubmit.Enabled = false;
                return false;
            }
            else
            {
                return true;
            }
        }
        private void checkAllInput()
        {
            Boolean cont = false;

            //Check Name, DOB, Address and Contact
            if (checkName() && checkDOB() && checkAddress() && checkContact())
            {
                cont = true;
            }
            else
            {
                cont = false;
            }

            if (!cont)
            { //Has invalid info entered
                btnSubmit.Enabled = false;
            }
            else
            { //Valid info entered
                btnSubmit.Enabled = true;
            }
        }

        protected void txtAddress_TextChanged(object sender, EventArgs e)
        {
            checkAllInput();
        }

        protected void txtContact_TextChanged(object sender, EventArgs e)
        {
            checkAllInput();
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            txtName.Text = string.Empty;
            cldDOB.SelectedDate = DateTime.Now.AddDays(1);
            txtContact.Text = string.Empty;
            txtAddress.Text = string.Empty;

            Response.Redirect("~/Profile.aspx");
        }
    }
}