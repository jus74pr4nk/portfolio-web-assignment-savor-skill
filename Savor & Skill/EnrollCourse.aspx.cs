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
using System.Collections;

namespace Savor___Skill
{
    public partial class EnrollCourse : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                //CheckBox list Data Binding
                cblBreadList.DataSourceID = "sdsBreadSchedule";
                cblBreadList.DataBind();

                cblCakeList.DataSourceID = "sdsCakeSchedule";
                cblCakeList.DataBind();

                cblCookieList.DataSourceID = "sdsCookieSchedule";
                cblCookieList.DataBind();

                cblDessertList.DataSourceID = "sdsDessertSchedule";
                cblDessertList.DataBind();

                cblMainDishList.DataSourceID = "sdsMainDishSchedule";
                cblMainDishList.DataBind();

                cblSideDishList.DataSourceID = "sdsSideDishSchedule";
                cblSideDishList.DataBind();

                //Repeater Data Binding
                breadRepeater.DataSourceID = "sdsBreadRepeater";
                breadRepeater.DataBind();

                cakeRepeater.DataSourceID = "sdsCakeRepeater";
                cakeRepeater.DataBind();

                cookieRepeater.DataSourceID = "sdsCookieRepeater";
                cookieRepeater.DataBind();

                dessertRepeater.DataSourceID = "sdsDessertRepeater";
                dessertRepeater.DataBind();

                mainDishRepeater.DataSourceID = "sdsMainDishRepeater";
                mainDishRepeater.DataBind();

                sideDishRepeater.DataSourceID = "sdsSideDishRepeater";
                sideDishRepeater.DataBind();
                

                this.Session["noOfCourse"] = "0";
                this.Session["total"] = "0";
                
                lblSelectedCourse.Text = (String)this.Session["str"];
                lblSelectedCourse.Text = "";
                lblNoOfCourse.Text = string.Empty;
                lblNoCourseSelected.Visible = false;
                btnProceed.Visible = false;
                btnProceed.Enabled = false;
                lblProceed.Text = string.Empty;

                //Check which course current user has enrolled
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

                //2) Retrieve all scheduleID from Registration table
                string retrieveScheduleID = "SELECT scheduleID FROM Registration WHERE custID = @custID;";
                sqlCmd = new SqlCommand(retrieveScheduleID, conn);
                sqlCmd.Parameters.AddWithValue("@custID", custID);
                SqlDataReader scheduleIDList = sqlCmd.ExecuteReader();

                //3) Store scheduleID into session variable to prevent lost because of loading master page
                Session["scheduleIDList"] = new ArrayList();
                ArrayList arrayID = new ArrayList();
                int count = 0;
                
                while(scheduleIDList.Read())
                {
                    arrayID.Add(scheduleIDList["scheduleID"].ToString());
                    count++;
                }

                Session["scheduleIDList"] = arrayID;

                this.Session["count"] = count.ToString();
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

        //---------------------------------------------------------------------------------
        //Check number of items in each check box after data binding, if no courses, then show no course label for each of the following category
        protected void cblBreadList_DataBound(object sender, EventArgs e)
        {
            if(cblBreadList.Items.Count < 1)
            {
                lblBreadNoCourse.Visible = true; //Currently there is no course available in bread category.
            }
        }

        protected void cblCakeList_DataBound(object sender, EventArgs e)
        {
            if (cblCakeList.Items.Count < 1)
            {
                lblCakeNoCourse.Visible = true;
            }
        }

        protected void cblCookieList_DataBound(object sender, EventArgs e)
        {
            if (cblCookieList.Items.Count < 1)
            {
                lblCookieNoCourse.Visible = true;
            }
        }

        protected void cblDessertList_DataBound(object sender, EventArgs e)
        {
            if (cblDessertList.Items.Count < 1)
            {
                lblDessertNoCourse.Visible = true;
            }
        }

        protected void cblMainDishList_DataBound(object sender, EventArgs e)
        {
            if (cblMainDishList.Items.Count < 1)
            {
                lblMainDishNoCourse.Visible = true;
            }
        }

        protected void cblSideDishList_DataBound(object sender, EventArgs e)
        {
            if (cblSideDishList.Items.Count < 1)
            {
                lblSideDishNoCourse.Visible = true;
            }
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
                    this.Session["str"] += (j + 1) + ") " + cblBreadList.Items[i].Text.ToString() + "<br />";
                    total += getPrice(cblBreadList.Items[i].Value.ToString());
                    j++;
                }
            }
            

            //Cake
            for (int i = 0; i < cblCakeList.Items.Count; i++)
            {
                if (cblCakeList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblCakeList.Items[i].Text.ToString() + "<br />";
                    total += getPrice(cblCakeList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Cookie
            for (int i = 0; i < cblCookieList.Items.Count; i++)
            {
                if (cblCookieList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblCookieList.Items[i].Text.ToString() + "<br />";
                    total += getPrice(cblCookieList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Dessert
            for (int i = 0; i < cblDessertList.Items.Count; i++)
            {
                if (cblDessertList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblDessertList.Items[i].Text.ToString() + "<br />";
                    total += getPrice(cblDessertList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Main Dish
            for (int i = 0; i < cblMainDishList.Items.Count; i++)
            {
                if (cblMainDishList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblMainDishList.Items[i].Text.ToString() + "<br />";
                    total += getPrice(cblMainDishList.Items[i].Value.ToString());
                    j++;
                }
            }

            //Side Dish
            for (int i = 0; i < cblSideDishList.Items.Count; i++)
            {
                if (cblSideDishList.Items[i].Selected)
                {
                    this.Session["str"] += (j + 1) + ") " + cblSideDishList.Items[i].Text.ToString() + "<br />";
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
            //Repeater
            int startCount = 0;
            int courseTicked = 0;
            
            foreach(RepeaterItem item in breadRepeater.Items)
            {
                CheckBox ch = item.FindControl("breadCheckbox") as CheckBox;
                if (ch.Checked)
                {
                    cblBreadList.Items[startCount].Selected = true;
                    courseTicked++;
                }
                startCount++;
            }

            startCount = 0;
            foreach (RepeaterItem item in cakeRepeater.Items)
            {
                CheckBox ch = item.FindControl("cakeCheckbox") as CheckBox;
                if (ch.Checked)
                {
                    cblCakeList.Items[startCount].Selected = true;
                    courseTicked++;
                }
                startCount++;
            }

            startCount = 0;
            foreach (RepeaterItem item in cookieRepeater.Items)
            {
                CheckBox ch = item.FindControl("cookieCheckbox") as CheckBox;
                if (ch.Checked)
                {
                    cblCookieList.Items[startCount].Selected = true;
                    courseTicked++;
                }
                startCount++;
            }

            startCount = 0;
            foreach (RepeaterItem item in dessertRepeater.Items)
            {
                CheckBox ch = item.FindControl("dessertCheckbox") as CheckBox;
                if (ch.Checked)
                {
                    cblDessertList.Items[startCount].Selected = true;
                    courseTicked++;
                }
                startCount++;
            }

            startCount = 0;
            foreach (RepeaterItem item in mainDishRepeater.Items)
            {
                CheckBox ch = item.FindControl("mainDishCheckbox") as CheckBox;
                if (ch.Checked)
                {
                    cblMainDishList.Items[startCount].Selected = true;
                    courseTicked++;
                }
                startCount++;
            }

            startCount = 0;
            foreach (RepeaterItem item in sideDishRepeater.Items)
            {
                CheckBox ch = item.FindControl("sideDishCheckbox") as CheckBox;
                if (ch.Checked)
                {
                    cblSideDishList.Items[startCount].Selected = true;
                    courseTicked++;
                }
                startCount++;
            }

            addCourseText();

            int noOfCourse = Convert.ToInt32(this.Session["noOfCourse"]);
            int noOfEnrolledCourse = Convert.ToInt32(this.Session["count"]);
            //ArrayList listScheduleID = new ArrayList();
            string[] listScheduleID = new string[noOfEnrolledCourse];

            if (noOfCourse < 1 && courseTicked < 1)
            {
                lblNoCourseSelected.Visible = true;
                lblProceed.Text = "Please check again before proceed to payment.";
                btnProceed.Visible = false;
                btnProceed.Enabled = false;
            }//Determine which schedule has been registered. if user chooses the same one, prompt message
            else
            {
                string msg = "";
                int startIndex = 0;
                int enrolledCourseNo = 0;
                ArrayList scheduleIDArray = new ArrayList();
                scheduleIDArray = (ArrayList)Session["scheduleIDList"];

                foreach (var item in scheduleIDArray)
                {
                    if (startIndex < noOfEnrolledCourse)
                    {
                        listScheduleID[startIndex] = item.ToString();
                        startIndex++;
                    }
                }

                int numbering = 1;
                //Bread
                for (int i = 0; i < cblBreadList.Items.Count; i++)
                {
                    if (cblBreadList.Items[i].Selected)
                    {
                        for (int j = 0; j < listScheduleID.Length; j++)
                        {
                            if (listScheduleID[j].Equals(cblBreadList.Items[i].Value.ToString()))
                            {
                                enrolledCourseNo++;
                                msg += numbering + ") " + cblBreadList.Items[i].Text + "<br />";
                                numbering++;
                            }
                        }
                    }
                }

                //Cake
                for (int i = 0; i < cblCakeList.Items.Count; i++)
                {
                    if (cblCakeList.Items[i].Selected)
                    {
                        for (int j = 0; j < listScheduleID.Length; j++)
                        {
                            if (listScheduleID[j].Equals(cblCakeList.Items[i].Value.ToString()))
                            {
                                enrolledCourseNo++;
                                msg += numbering + ") " + cblCakeList.Items[i].Text + "<br />";
                                numbering++;
                            }
                        }
                    }
                }

                //Cookie
                for (int i = 0; i < cblCookieList.Items.Count; i++)
                {
                    if (cblCookieList.Items[i].Selected)
                    {
                        for (int j = 0; j < listScheduleID.Length; j++)
                        {
                            if (listScheduleID[j].Equals(cblCookieList.Items[i].Value.ToString()))
                            {
                                enrolledCourseNo++;
                                msg += numbering + ") " + cblCookieList.Items[i].Text + "<br />";
                                numbering++;
                            }
                        }
                    }
                }

                //Dessert
                for (int i = 0; i < cblDessertList.Items.Count; i++)
                {
                    if (cblDessertList.Items[i].Selected)
                    {
                        for (int j = 0; j < listScheduleID.Length; j++)
                        {
                            if (listScheduleID[j].Equals(cblDessertList.Items[i].Value.ToString()))
                            {
                                enrolledCourseNo++;
                                msg += numbering + ") " + cblDessertList.Items[i].Text + "<br />";
                                numbering++;
                            }
                        }
                    }
                }

                //Main Dish
                for (int i = 0; i < cblMainDishList.Items.Count; i++)
                {
                    if (cblMainDishList.Items[i].Selected)
                    {
                        for (int j = 0; j < listScheduleID.Length; j++)
                        {
                            if (listScheduleID[j].Equals(cblMainDishList.Items[i].Value.ToString()))
                            {
                                enrolledCourseNo++;
                                msg += numbering + ") " + cblMainDishList.Items[i].Text + "<br />";
                                numbering++;
                            }
                        }
                    }
                }

                //Side Dish
                for (int i = 0; i < cblSideDishList.Items.Count; i++)
                {
                    if (cblSideDishList.Items[i].Selected)
                    {
                        for (int j = 0; j < listScheduleID.Length; j++)
                        {
                            if (listScheduleID[j].Equals(cblSideDishList.Items[i].Value.ToString()))
                            {
                                enrolledCourseNo++;
                                msg += numbering + ") " + cblSideDishList.Items[i].Text + "<br />";
                                numbering++;
                            }
                        }
                    }
                }

                if (enrolledCourseNo > 0)
                { //Cannot proceed to payment
                    lblAlreadyEnroll.Text = "You cannot proceed to payment. Because you already have enrolled in the course below: <br />" + msg;
                    btnProceed.Visible = false;
                    btnProceed.Enabled = false;
                }
                else
                { //Proceed to payment
                    lblAlreadyEnroll.Text = string.Empty;
                    lblNoCourseSelected.Visible = false;
                    lblProceed.Text = "You can proceed to payment. Welcome! Press the button below.";
                    btnProceed.Visible = true;
                    btnProceed.Enabled = true;
                }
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

            lblSelectedCourse.Text = "";
            lblNoOfCourse.Text = "";
            lblNoCourseSelected.Visible = false;
            lblAlreadyEnroll.Text = "";
            lblTotal.Text = "";
            lblProceed.Text = "";
            btnProceed.Visible = false;
            btnProceed.Enabled = false;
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