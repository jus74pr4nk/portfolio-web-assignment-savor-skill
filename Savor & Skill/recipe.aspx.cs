using System;
using System.Collections.Generic;
using System.Diagnostics;
using System.Web.UI;
using static Savor___Skill.Course;

namespace Savor___Skill
{
    public partial class recipe : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                
                List<CourseInfo> selectedCourses = Session["SelectedCourses"] as List<CourseInfo>;

              
                if (selectedCourses != null && selectedCourses.Count > 0)
                {
                   
                    CourseInfo firstSelectedCourse = selectedCourses[0];

                    lblfoodname.Text = firstSelectedCourse.FoodName;
                    lbldate.Text = string.Join(" and ", firstSelectedCourse.CourseDates);
                    lbltime.Text = firstSelectedCourse.CourseTime;
                    Literalingredient.Text = firstSelectedCourse.Ingredient;
                    Literalrecipe.Text = firstSelectedCourse.Recipe;
                }
            }
        }
    }
}
