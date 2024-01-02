using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using static Savor___Skill.Course;

namespace Savor___Skill
{
    public partial class recipe : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

            if (!IsPostBack)
            {
                // Retrieve the selected course from session
                CourseInfo selectedCourse = Session["SelectedCourse"] as CourseInfo;
                Debug.WriteLine($"Retrieved CourseID from database: {selectedCourse.CourseID}");


                // Use selectedCourse to populate the labels or other controls on the page
                if (selectedCourse != null)
                {
                    lblfoodname.Text = selectedCourse.FoodName;
                    lbldate.Text = selectedCourse.CourseDate;
                    lbltime.Text = selectedCourse.CourseTime;
                    Literalingredient.Text = selectedCourse.Ingredient;
                    Literalrecipe.Text = selectedCourse.Recipe;
                }
            }
        }
    }
}