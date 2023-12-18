using System;
using System.Collections.Generic;
using System.Linq;
using System.Runtime.CompilerServices;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Configuration;
using System.Data.SqlClient;
using System.Reflection;

namespace Savor___Skill
{
    public partial class EnrollCourse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                this.Session["noOfCourse"] = "0";
                this.Session["total"] = "0";
                lblSelectedCourse.Text = (String)this.Session["str"];
                lblNoOfCourse.Text = string.Empty;
                lblNoCourseSelected.Visible = false;
                btnProceed.Visible = false;
                btnProceed.Enabled = false;
                lblProceed.Text = string.Empty;
            }
        }

        //--------------------------------------------------------------------------
        //EnrollCourse Class property used for crosspagepostback
        protected CheckBoxList ErC_cblBreadList;
        protected CheckBoxList ErC_cblCakeList;
        protected CheckBoxList ErC_cblCookieList;
        protected CheckBoxList ErC_cblDessertList;
        protected CheckBoxList ErC_cblMainDishList;
        protected CheckBoxList ErC_cblSideDishList;
        protected double ErC_Total = 0.00f;

        // Expose the CheckBoxList as a property
        public CheckBoxList BreadList
        {
            get { return ErC_cblBreadList; }
        }

        public CheckBoxList CakeList
        {
            get { return ErC_cblCakeList; }
        }

        public CheckBoxList CookieList
        {
            get { return ErC_cblCookieList; }
        }

        public CheckBoxList DessertList
        {
            get { return ErC_cblDessertList; }
        }

        public CheckBoxList MainDishList
        {
            get { return ErC_cblMainDishList; }
        }

        public CheckBoxList SideDishList
        {
            get { return ErC_cblSideDishList; }
        }

        public double Total
        {
            get { return ErC_Total; }
        }

        //------------------------------------------------------------------------------

        protected void cblBreadList_SelectedIndexChanged(object sender, EventArgs e)
        {
            addCourseText();
        }

        protected void cblCakeList_SelectedIndexChanged(object sender, EventArgs e)
        {
            addCourseText();
        }

        protected void cblCookieList_SelectedIndexChanged(object sender, EventArgs e)
        {
            addCourseText();
        }

        protected void cblDessertList_SelectedIndexChanged(object sender, EventArgs e)
        {
            addCourseText();
        }

        protected void cblMainDishList_SelectedIndexChanged(object sender, EventArgs e)
        {
            addCourseText();
        }

        protected void cblSideDishList_SelectedIndexChanged(object sender, EventArgs e)
        {
            addCourseText();
        }

        private void addCourseText()
        {
            btnProceed.Enabled = false;
            double total = 0.00f;
            this.Session["str"] = "";
            int j = 0;
            //Bread
            for (int i = 0; i < cblBreadList.Items.Count; i++)
            {
                if (cblBreadList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblBreadList.Items[i].Text.ToString() + "\n";
                    total += getPrice(cblBreadList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Cake
            for (int i = 0; i < cblCakeList.Items.Count; i++)
            {
                if (cblCakeList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblCakeList.Items[i].Text.ToString() + "\n";
                    total += getPrice(cblCakeList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Cookie
            for (int i = 0; i < cblCookieList.Items.Count; i++)
            {
                if (cblCookieList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblCookieList.Items[i].Text.ToString() + "\n";
                    total += getPrice(cblCookieList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Dessert
            for (int i = 0; i < cblDessertList.Items.Count; i++)
            {
                if (cblDessertList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblDessertList.Items[i].Text.ToString() + "\n";
                    total += getPrice(cblDessertList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Main Dish
            for (int i = 0; i < cblMainDishList.Items.Count; i++)
            {
                if (cblMainDishList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblMainDishList.Items[i].Text.ToString() + "\n";
                    total += getPrice(cblMainDishList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Side Dish
            for (int i = 0; i < cblSideDishList.Items.Count; i++)
            {
                if (cblSideDishList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblSideDishList.Items[i].Text.ToString() + "\n";
                    total += getPrice(cblSideDishList.Items[i].Value.ToString());
                    j++;
                }
            }

            lblSelectedCourse.Text = (String)this.Session["str"];
            lblNoOfCourse.Text = "You have selected " + j + " course(s).";
            lblTotal.Text = "Total: RM " + total.ToString("0.00");
            this.Session["total"] = total.ToString("0.00");
            this.Session["noOfCourse"] = j;
        }

        private double getPrice(string scheduleID)
        {
            double price = 0.00f;
            SqlConnection conn;
            string strCon = ConfigurationManager.ConnectionStrings["LocalSqlServer"].ConnectionString;
            //"SAVORSKILLDB";
            conn = new SqlConnection(strCon);
            conn.Open();

            string strRetrieve = "SELECT CAST(Course.coursePrice AS decimal(10, 2)) AS coursePrice " +
                                 "FROM Course INNER JOIN Schedule ON Course.courseID = Schedule.courseID " +
                                 "WHERE (Schedule.scheduleID = @scheduleID)";

            SqlCommand sqlCmd = new SqlCommand(strRetrieve, conn);
            sqlCmd.Parameters.AddWithValue("@scheduleID", scheduleID);
            price = Convert.ToDouble(sqlCmd.ExecuteScalar());

            conn.Close();
            return price;
        }

        protected void btnEnroll_Click(object sender, EventArgs e)
        {
            int noOfCourse = Convert.ToInt32(this.Session["noOfCourse"]);
            if (noOfCourse < 1)
            {
                lblNoCourseSelected.Visible = true;
                lblProceed.Text = "Please check again before proceed to payment.";
                btnProceed.Visible = false;
                btnProceed.Enabled = false;
            }
            else
            {
                lblNoCourseSelected.Visible = false;
                lblProceed.Text = "You can proceed to payment. Welcome! Press the button below.";
                btnProceed.Visible = true;
                btnProceed.Enabled = true;
            }
        }

        protected void btnCancel_Click(object sender, EventArgs e)
        {
            //Untick everything
            //Bread
            for (int i = 0; i < cblBreadList.Items.Count; i++)
            {
                if (cblBreadList.Items[i].Selected)
                {
                    cblBreadList.Items[i].Selected = false;
                }
            }

            //Cake
            for (int i = 0; i < cblCakeList.Items.Count; i++)
            {
                if (cblCakeList.Items[i].Selected)
                {
                    cblCakeList.Items[i].Selected = false;
                }
            }

            //Cookie
            for (int i = 0; i < cblCookieList.Items.Count; i++)
            {
                if (cblCookieList.Items[i].Selected)
                {
                    cblCookieList.Items[i].Selected = false;
                }
            }

            //Dessert
            for (int i = 0; i < cblDessertList.Items.Count; i++)
            {
                if (cblDessertList.Items[i].Selected)
                {
                    cblDessertList.Items[i].Selected = false;
                }
            }

            //Main Dish
            for (int i = 0; i < cblMainDishList.Items.Count; i++)
            {
                if (cblMainDishList.Items[i].Selected)
                {
                    cblMainDishList.Items[i].Selected = false;
                }
            }

            //Side Dish
            for (int i = 0; i < cblSideDishList.Items.Count; i++)
            {
                if (cblSideDishList.Items[i].Selected)
                {
                    cblSideDishList.Items[i].Selected = false;
                }
            }
        }

        protected void btnProceed_Click(object sender, EventArgs e)
        {
            //Purpose Postback to Payment
            ErC_cblBreadList = cblBreadList;
            ErC_cblCakeList = cblCakeList;
            ErC_cblCookieList = cblCookieList;
            ErC_cblDessertList = cblDessertList;
            ErC_cblMainDishList = cblMainDishList;
            ErC_cblSideDishList = cblSideDishList;
            ErC_Total = Convert.ToDouble(this.Session["total"]);
        }
    }
}