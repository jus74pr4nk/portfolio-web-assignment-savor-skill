using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.CreateAccount
{
    public partial class userInfo : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                btnNext.Enabled = false;
                lblAddressErrMsg.Visible = false;
                lblContactErrMsg.Visible = false;
                lblNameErrMsg.Visible = false;
                lblDOBErrMsg.Visible = false;
                cldDOB.SelectedDate = DateTime.Now.AddDays(1);
            }
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            //SqlConnection conn;
            //string strCon = ConfigurationManager.ConnectionStrings["SAVORSKILLDB"].ConnectionString;
            ////"SAVORSKILLDB";
            //conn = new SqlConnection(strCon);
            //conn.Open();

            ////string strRetrieve = "SELECT UserId FROM aspnet_Users WHERE UserName = @UserName;";
            ////SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);

            //string strRetrieve = "SELECT COUNT(*) FROM Profile;";
            //SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            //int result = Convert.ToInt32(sqlCmd.ExecuteScalar());
            //int index = result + 1;
            //int initLesson = 0;

            //string strInsert = "INSERT INTO Profile ([index], custName, custDOB, noLessonReg, custAddress, custContact) VALUES (@index, @userName, @DOB, @numOfLesson, @address, @contact);";
            //sqlCmd = new SqlCommand(strInsert, conn);
            //sqlCmd.Parameters.AddWithValue("@index", index);
            //sqlCmd.Parameters.AddWithValue("@userName", txtName.Text.Trim());
            //sqlCmd.Parameters.AddWithValue("@DOB", cldDOB.SelectedDate);
            //sqlCmd.Parameters.AddWithValue("@numOfLesson", initLesson);
            //sqlCmd.Parameters.AddWithValue("@address", txtAddress.Text.Trim());
            //sqlCmd.Parameters.AddWithValue("@contact", txtContact.Text.Trim());
            //int insertNum = Convert.ToInt32(sqlCmd.ExecuteScalar());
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
                lblNameErrMsg.Visible = true;
                btnNext.Enabled = false;
                return false;
            }
            else
            { //Valid Name
                lblNameErrMsg.Visible = false;
                return true;
            }
        }

        protected void cldDOB_SelectionChanged(object sender, EventArgs e)
        {
            checkAllInput();
        }

        private Boolean checkDOB()
        {
            lblDOB.Text = cldDOB.SelectedDate.ToShortDateString();

            //Check date
            if (lblDOB.Text.Length < 1)
            { //No date selected
                lblDOBErrMsg.Visible = true;
                btnNext.Enabled = false;
                return false;
            }
            else
            { //Date selected
                //Check if date selected is greater than today's date
                if (cldDOB.SelectedDate > DateTime.Now.Date)
                {
                    //Greater / Incorrect
                    lblDOBErrMsg.Visible = true;
                    btnNext.Enabled = false;
                    return false;
                }
                else
                {  //Lesser or equal / Correct
                    lblDOBErrMsg.Visible = false;
                    return true;
                }
            }
        }

        protected void txtAddress_TextChanged(object sender, EventArgs e)
        {
            checkAllInput();
        }

        private Boolean checkAddress()
        {
            string address = txtAddress.Text.Trim();

            if (address.Length < 1)
            { //No address enter
                lblAddressErrMsg.Visible = true;
                btnNext.Enabled = false;
                return false;
            }
            else
            {
                lblAddressErrMsg.Visible = false;
                return true;
            }
        }
        protected void txtContact_TextChanged(object sender, EventArgs e)
        {
            checkAllInput();
        }

        private Boolean checkContact()
        {
            string contact_str = txtContact.Text.Trim();
            if (contact_str.Length < 10 || contact_str.Length > 11)
            { //Incorrect contact num length
                btnNext.Enabled = false;
                lblContactErrMsg.Visible = true;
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
                        btnNext.Enabled = false;
                        lblContactErrMsg.Visible = true;
                        return false;
                    }
                }
                lblContactErrMsg.Visible = false;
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
                btnNext.Enabled = false;
            }
            else
            { //Valid info entered
                btnNext.Enabled = true;
            }
        }
    }
}