using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill.Admin
{
    public partial class AccountManagement : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if(!IsPostBack)
            {
                lblConfirm.Visible = false;
                btnYes.Visible = false;
                btnYes.Enabled = false;
                btnNo.Visible = false;
                btnNo.Enabled = false;
            }
        }

        protected void btnDelete_Click(object sender, EventArgs e)
        {
            lblConfirm.Visible = true;
            btnYes.Visible =  true;
            btnYes.Enabled = true;
            btnNo.Visible = true;
            btnNo.Enabled = true;
        }

        protected void btnNo_Click(object sender, EventArgs e)
        {
            lblConfirm.Visible = false;
            btnYes.Visible = false;
            btnYes.Enabled = false;
            btnNo.Visible = false;
            btnNo.Enabled = false;
        }

        protected void btnYes_Click(object sender, EventArgs e)
        {
            GridViewRow gvr = gvAccountList.SelectedRow;
            string custID = gvr.Cells[1].Text;
        }
    }
}