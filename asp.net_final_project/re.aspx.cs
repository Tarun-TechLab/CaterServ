using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace asp.net_final_project
{
    public partial class re : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["Email"] != null)
            {
                if (!IsPostBack)
                {
                    txtEmail.Text = Session["Email"].ToString();
                }
            }
            else
            {
                Response.Redirect("login.aspx");
            }
        }

        void getcon()
        {
            con = new SqlConnection(s);

            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
        }

        void clear()
        {
            ddlState.SelectedIndex = 0;

            ddlCity.Items.Clear();
            ddlCity.Items.Add(new ListItem("Select City", ""));

            ddlEventType.SelectedIndex = 0;
            ddlFoodType.SelectedIndex = 0;

            txtTables.Text = "";
            txtContact.Text = "";
            txtDate.Text = "";
            txtEmail.Text = Session["Email"].ToString();

            filldishes();
        }

        void filldishes()
        {
            getcon();
            da = new SqlDataAdapter("SELECT * FROM Menu_tbl WHERE FoodType='" + ddlFoodType.SelectedValue + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
            con.Close();
        }

        protected void ddlState_SelectedIndexChanged(object sender, EventArgs e)
        {
            ddlCity.Items.Clear();
            ddlCity.Items.Add(new ListItem("Select City", ""));

            if (ddlState.SelectedValue == "Gujarat")
            {
                ddlCity.Items.Add("Ahmedabad");
                ddlCity.Items.Add("Surat");
                ddlCity.Items.Add("Vadodara");
                ddlCity.Items.Add("Rajkot");
                ddlCity.Items.Add("Bhavnagar");
            }
            else if (ddlState.SelectedValue == "Punjab")
            {
                ddlCity.Items.Add("Amritsar");
                ddlCity.Items.Add("Ludhiana");
                ddlCity.Items.Add("Jalandhar");
                ddlCity.Items.Add("Patiala");
                ddlCity.Items.Add("Bathinda");
            }
            else if (ddlState.SelectedValue == "Maharashtra")
            {
                ddlCity.Items.Add("Mumbai");
                ddlCity.Items.Add("Pune");
                ddlCity.Items.Add("Nagpur");
                ddlCity.Items.Add("Nashik");
                ddlCity.Items.Add("Aurangabad");
            }
            else if (ddlState.SelectedValue == "Rajasthan")
            {
                ddlCity.Items.Add("Jaipur");
                ddlCity.Items.Add("Udaipur");
                ddlCity.Items.Add("Jodhpur");
                ddlCity.Items.Add("Kota");
                ddlCity.Items.Add("Ajmer");
            }
            else if (ddlState.SelectedValue == "Delhi")
            {
                ddlCity.Items.Add("New Delhi");
                ddlCity.Items.Add("Dwarka");
                ddlCity.Items.Add("Rohini");
                ddlCity.Items.Add("Saket");
                ddlCity.Items.Add("Karol Bagh");
            }
            else if (ddlState.SelectedValue == "Karnataka")
            {
                ddlCity.Items.Add("Bengaluru");
                ddlCity.Items.Add("Mysuru");
                ddlCity.Items.Add("Mangaluru");
                ddlCity.Items.Add("Hubballi");
                ddlCity.Items.Add("Belagavi");
            }
            else if (ddlState.SelectedValue == "Uttar Pradesh")
            {
                ddlCity.Items.Add("Lucknow");
                ddlCity.Items.Add("Kanpur");
                ddlCity.Items.Add("Agra");
                ddlCity.Items.Add("Varanasi");
                ddlCity.Items.Add("Noida");
            }
            else if (ddlState.SelectedValue == "West Bengal")
            {
                ddlCity.Items.Add("Kolkata");
                ddlCity.Items.Add("Howrah");
                ddlCity.Items.Add("Durgapur");
                ddlCity.Items.Add("Siliguri");
                ddlCity.Items.Add("Asansol");
            }
        }

        protected void ddlFoodType_SelectedIndexChanged(object sender, EventArgs e)
        {
            filldishes();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (ddlState.SelectedValue == "" || ddlCity.SelectedValue == "" || ddlEventType.SelectedValue == "" || ddlFoodType.SelectedValue == "" || txtTables.Text == "" || txtContact.Text == "" || txtDate.Text == "" || txtEmail.Text == "")
            {
                Label1.Text = "Please fill all the details.";
            }
            else
            {
                int total = 0;
                List<string> dishes = new List<string>();

                foreach (GridViewRow row in GridView1.Rows)
                {
                    DropDownList ddlqty = (DropDownList)row.FindControl("DropDownList1");
                    int qty = int.Parse(ddlqty.SelectedValue);

                    if (qty > 0)
                    {
                        Label lblName = (Label)row.FindControl("lblName");
                        Label lblPrice = (Label)row.FindControl("lblPrice");

                        dishes.Add(lblName.Text + " x " + qty);
                        total += Convert.ToInt32(lblPrice.Text) * qty;
                    }
                }

                string dishlist = string.Join(", ", dishes);

                getcon();
                cmd = new SqlCommand(
                    "INSERT INTO Booking_tbl " +
                    "(UserEmail, StateName, City, EventType, FoodType, NoOfTables, Mobile, EventDate, Email, Dishes, Total, Status, EstTime, Note, BookDate) " +
                    "VALUES ('" +
                    Session["Email"] + "','" +
                    ddlState.SelectedValue + "','" +
                    ddlCity.SelectedValue + "','" +
                    ddlEventType.SelectedValue + "','" +
                    ddlFoodType.SelectedValue + "','" +
                    txtTables.Text + "','" +
                    txtContact.Text + "','" +
                    txtDate.Text + "','" +
                    txtEmail.Text + "','" +
                    dishlist + "','" +
                    total + "','Pending','','','" +
                    DateTime.Now.ToString("dd-MM-yyyy") + "')",
                    con
                );
                cmd.ExecuteNonQuery();
                con.Close();

                clear();
                Label1.Text = "Your booking request is sent. Total: Rs. " + total + ". You can follow its status in My Profile.";
            }
        }
    }
}