using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                CreateUserWizard1.Visible = false;
            }
        }

        protected void CreateUserWizard1_CreatedUser(object sender, EventArgs e)
        {
            
        }

        protected void btnNext_Click(object sender, EventArgs e)
        {
            Boolean cont = false;
            string contact_str = txtContact.Text.Trim();

            //Check calendar input
            if (lblDOB.Text.Length < 1)
            {
                cont = false;
            }
            else
            {
                if (!(cldDOB.SelectedDate > DateTime.Now.Date))
                {
                    //Check whether contact number only contain number (ASCII 48 - 57)
                    if (contact_str.Length < 10 || contact_str.Length > 11)
                    {
                        cont = false;
                    }
                    else
                    {
                        for (int i = 0; i < contact_str.Length; i++)
                        {
                            char c = contact_str[i];
                            int j = (int)Convert.ToChar(c);

                            if (j < 48 || j > 57)
                            {
                                cont = false; break;
                            }
                            else
                            {
                                cont = true;
                            }
                        }
                    }
                }
                else
                {//Date select greater than today
                    cont = false;
                }
            }
            if (!cont)
            {
                CreateUserWizard1.Visible = false;
            }
            else
            {
                CreateUserWizard1.Visible = true;
            }
        }

        protected void txtName_TextChanged(object sender, EventArgs e)
        {
            string name = txtName.Text;

            if(name.Length < 1)
            {
                CreateUserWizard1.Visible = false;
            }
        }

        protected void cldDOB_SelectionChanged(object sender, EventArgs e)
        {
            lblDOB.Text = cldDOB.SelectedDate.ToShortDateString();
            if (lblDOB.Text.Length < 1) {
                CreateUserWizard1.Visible = false;
            }

            if (cldDOB.SelectedDate > DateTime.Now.Date)
            {
                CreateUserWizard1.Visible = false;
            }
        }

        protected void txtAddress_TextChanged(object sender, EventArgs e)
        {
            string address = txtAddress.Text;

            if (address.Length < 1)
            {
                CreateUserWizard1.Visible = false;
            }
        }
    }
}