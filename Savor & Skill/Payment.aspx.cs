using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Savor___Skill
{
    public partial class Payment : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (PreviousPage != null && PreviousPage.IsCrossPagePostBack)
            {
                EnrollCourse enrollCoursePage = PreviousPage as EnrollCourse;
                CheckBoxList cblBreadList = enrollCoursePage.BreadList;


                this.Session.Add("BreadList", cblBreadList.Items);
            }
        }

        protected void DropDownList1_SelectedIndexChanged(object sender, EventArgs e)
        {

        }

        protected void txtCardNum_TextChanged(object sender, EventArgs e)
        {

        }

        protected void txtCardCode_TextChanged(object sender, EventArgs e)
        {

        }

        protected void txtCardName_TextChanged(object sender, EventArgs e)
        {

        }
    }
}