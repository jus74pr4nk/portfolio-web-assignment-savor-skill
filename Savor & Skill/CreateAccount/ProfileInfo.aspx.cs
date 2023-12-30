using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.CreateAccount
{
    public partial class ProfileInfo : System.Web.UI.Page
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

        //ProfileInfo Class property used for crosspagepostback
        private TextBox PfI_txtName;
        private Calendar PfI_cldDOB;
        private TextBox PfI_txtAddress;
        private TextBox PfI_txtContact;

        //Expose all the properties
        public TextBox Name
        {
            get { return PfI_txtName; }
        }

        public Calendar DOB
        {
            get { return PfI_cldDOB; }
        }

        public TextBox Address
        {
            get { return PfI_txtAddress; }
        }

        public TextBox Contact
        {
            get { return PfI_txtContact; }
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

        protected void btnNext_Click(object sender, EventArgs e)
        {
            //Purpose Postback to CreateAccount
            PfI_txtName = txtName;
            PfI_cldDOB = cldDOB;
            PfI_txtAddress = txtAddress;
            PfI_txtContact = txtContact;
        }
    }
}