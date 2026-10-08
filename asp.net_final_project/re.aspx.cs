//using System;
//using System.Collections.Generic;
//using System.Configuration;
//using System.Data;
//using System.Data.SqlClient;
//using System.Linq;
//using System.Web;
//using System.Web.UI;
//using System.Web.UI.WebControls;

//namespace asp.net_final_project
//{
//    public partial class re : System.Web.UI.Page
//    {

//        SqlConnection con;
//        SqlDataAdapter da;
//        DataSet ds;
//        SqlCommand cmd;


//        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;


//        protected void Page_Load(object sender, EventArgs e)
//        {
//            fillgrid();

//        }
//        // DATABASE CONNECTION
//        void getcon()
//        {
//            con = new SqlConnection(s);

//            if (con.State == ConnectionState.Closed)
//            {
//                con.Open();
//            }
//        }


//        // CLEAR FORM
//        void clear()
//        {
//            ddlCountry.SelectedIndex = 0;

//            ddlCity.Items.Clear();

//            ddlCity.Items.Add(
//                new ListItem("Select City", "")
//            );

//            ddlPalace.SelectedIndex = 0;

//            ddlEventType.SelectedIndex = 0;

//            ddlNoOfPalace.SelectedIndex = 0;

//            ddlFoodType.SelectedIndex = 0;

//            txtContact.Text = "";

//            txtDate.Text = "";

//            txtEmail.Text = "";
//        }


//        // DISPLAY DATA IN GRIDVIEW
//        void fillgrid()
//        {
//            getcon();

//            da = new SqlDataAdapter(
//                "SELECT * FROM emp",
//                con
//            );

//            ds = new DataSet();

//            da.Fill(ds);

//            GridView1.DataSource = ds;

//            GridView1.DataBind();

//            con.Close();
//        }


//        // LOAD DATA FOR EDIT
//        void filldata()
//        {
//            getcon();

//            da = new SqlDataAdapter(
//                "SELECT * FROM emp WHERE Id=" +
//                ViewState["Id"],
//                con
//            );

//            ds = new DataSet();

//            da.Fill(ds);


//            if (ds.Tables[0].Rows.Count > 0)
//            {
//                // COUNTRY
//                ddlCountry.SelectedValue =
//                    ds.Tables[0].Rows[0]["Country"].ToString();


//                // LOAD CITY ACCORDING TO COUNTRY
//                ddlCountry_SelectedIndexChanged(
//                    null,
//                    null
//                );


//                // CITY
//                ddlCity.SelectedValue =
//                    ds.Tables[0].Rows[0]["City"].ToString();


//                // PALACE
//                ddlPalace.SelectedValue =
//                    ds.Tables[0].Rows[0]["Palace"].ToString();


//                // EVENT TYPE
//                ddlEventType.SelectedValue =
//                    ds.Tables[0].Rows[0]["EventType"].ToString();


//                // NUMBER OF PALACE
//                ddlNoOfPalace.SelectedValue =
//                    ds.Tables[0].Rows[0]["NoOfPlace"].ToString();


//                // FOOD TYPE
//                ddlFoodType.SelectedValue =
//                    ds.Tables[0].Rows[0]["FoodType"].ToString();
//            }

//            con.Close();
//        }




//        protected void Button1_Click(object sender, EventArgs e)
//        {
//            // =========================
//            // INSERT
//            // =========================
//            if (Button1.Text == "Save")
//            {
//                getcon();


//                cmd = new SqlCommand(
//                    "INSERT INTO emp " +
//                    "(Country, City, Palace, EventType, NoOfPlace, FoodType, Mobile, Date, Email) " +
//                    "VALUES ('" +
//                    ddlCountry.SelectedValue + "','" +
//                    ddlCity.SelectedValue + "','" +
//                    ddlPalace.SelectedValue + "','" +
//                    ddlEventType.SelectedValue + "','" +
//                    ddlNoOfPalace.SelectedValue + "','" +
//                    ddlFoodType.SelectedValue + "','" +
//                    txtContact.Text + "','" +
//                    txtDate.Text + "','" +
//                    txtEmail.Text + "')",
//                    con
//                );


//                cmd.ExecuteNonQuery();

//                con.Close();


//                fillgrid();

//                clear();
//            }


//            // =========================
//            // UPDATE
//            // =========================
//            else
//            {
//                getcon();


//                cmd = new SqlCommand(
//                    "UPDATE emp SET " +
//                    "Country='" + ddlCountry.SelectedValue + "', " +
//                    "City='" + ddlCity.SelectedValue + "', " +
//                    "Palace='" + ddlPalace.SelectedValue + "', " +
//                    "EventType='" + ddlEventType.SelectedValue + "', " +
//                    "NoOfPlace='" + ddlNoOfPalace.SelectedValue + "', " +
//                    "FoodType='" + ddlFoodType.SelectedValue + "' " +
//                    "WHERE Id=" + ViewState["Id"],
//                    con
//                );


//                cmd.ExecuteNonQuery();

//                con.Close();


//                fillgrid();

//                clear();
//                Button1.Text = "Save";

//            }
//        }

//        protected void ddlCountry_SelectedIndexChanged(object sender, EventArgs e)
//        {

//        }

//        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
//        {
//            // =========================
//            // EDIT
//            // =========================
//            if (e.CommandName == "cmd_edt")
//            {
//                int id =
//                    Convert.ToInt32(e.CommandArgument);


//                ViewState["Id"] = id;


//                Button1.Text = "Update";


//                filldata();
//            }


//            // =========================
//            // DELETE
//            // =========================
//            else if (e.CommandName == "cmd_del")
//            {
//                getcon();


//                cmd = new SqlCommand(
//                    "DELETE FROM emp WHERE Id=" +
//                    e.CommandArgument,
//                    con
//                );


//                cmd.ExecuteNonQuery();

//                con.Close();


//                fillgrid();

//            }
//        }
//    }
//}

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
            fillgrid();

        }


        // DATABASE CONNECTION
        void getcon()
        {
            con = new SqlConnection(s);

            if (con.State == ConnectionState.Closed)
            {
                con.Open();
            }
        }


        // CLEAR FORM
        void clear()
        {
            ddlCountry.SelectedIndex = 0;

            ddlCity.Items.Clear();

            ddlCity.Items.Add(
                new ListItem("Select City", "")
            );

            ddlPalace.SelectedIndex = 0;

            ddlEventType.SelectedIndex = 0;

            ddlNoOfPalace.SelectedIndex = 0;

            ddlFoodType.SelectedIndex = 0;

            txtContact.Text = "";

            txtDate.Text = "";

            txtEmail.Text = "";
        }


        // DISPLAY DATA IN GRIDVIEW
        void fillgrid()
        {
            getcon();

            da = new SqlDataAdapter(
                "SELECT * FROM emp",
                con
            );

            ds = new DataSet();

            da.Fill(ds);

            GridView1.DataSource = ds;

            GridView1.DataBind();

            con.Close();
        }


        // LOAD DATA FOR EDIT
        void filldata()
        {
            getcon();

            da = new SqlDataAdapter(
                "SELECT * FROM emp WHERE Id=" +
                ViewState["Id"],
                con
            );

            ds = new DataSet();

            da.Fill(ds);


            if (ds.Tables[0].Rows.Count > 0)
            {
                ddlCountry.SelectedValue =
                    ds.Tables[0].Rows[0]["Country"].ToString();


                ddlCountry_SelectedIndexChanged(
                    null,
                    null
                );


                ddlCity.SelectedValue =
                    ds.Tables[0].Rows[0]["City"].ToString();


                ddlPalace.SelectedValue =
                    ds.Tables[0].Rows[0]["Palace"].ToString();


                ddlEventType.SelectedValue =
                    ds.Tables[0].Rows[0]["EventType"].ToString();


                ddlNoOfPalace.SelectedValue =
                    ds.Tables[0].Rows[0]["NoOfPlace"].ToString();


                ddlFoodType.SelectedValue =
                    ds.Tables[0].Rows[0]["FoodType"].ToString();
            }

            con.Close();
        }


        protected void Button1_Click(object sender, EventArgs e)
        {
            // INSERT
            if (Button1.Text == "Save")
            {
                getcon();


                cmd = new SqlCommand(
                    "INSERT INTO emp " +
                    "(Country, City, Palace, EventType, NoOfPlace, FoodType, Mobile, Date, Email) " +
                    "VALUES ('" +
                    ddlCountry.SelectedValue + "','" +
                    ddlCity.SelectedValue + "','" +
                    ddlPalace.SelectedValue + "','" +
                    ddlEventType.SelectedValue + "','" +
                    ddlNoOfPalace.SelectedValue + "','" +
                    ddlFoodType.SelectedValue + "','" +
                    txtContact.Text + "','" +
                    txtDate.Text + "','" +
                    txtEmail.Text + "')",
                    con
                );


                cmd.ExecuteNonQuery();

                con.Close();


                fillgrid();

                clear();
            }


            // UPDATE
            else
            {
                getcon();


                cmd = new SqlCommand(
                    "UPDATE emp SET " +
                    "Country='" + ddlCountry.SelectedValue + "', " +
                    "City='" + ddlCity.SelectedValue + "', " +
                    "Palace='" + ddlPalace.SelectedValue + "', " +
                    "EventType='" + ddlEventType.SelectedValue + "', " +
                    "NoOfPlace='" + ddlNoOfPalace.SelectedValue + "', " +
                    "FoodType='" + ddlFoodType.SelectedValue + "' " +
                    "WHERE Id=" + ViewState["Id"],
                    con
                );


                cmd.ExecuteNonQuery();

                con.Close();


                fillgrid();

                clear();

                Button1.Text = "Save";
            }
        }


        protected void ddlCountry_SelectedIndexChanged(object sender, EventArgs e)
        {

        }


        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            // EDIT
            if (e.CommandName == "cmd_edt")
            {
                int id =
                    Convert.ToInt32(e.CommandArgument);


                ViewState["Id"] = id;


                Button1.Text = "Update";


                filldata();
            }


            // DELETE
            else if (e.CommandName == "cmd_del")
            {
                getcon();


                cmd = new SqlCommand(
                    "DELETE FROM emp WHERE Id=" +
                    e.CommandArgument,
                    con
                );


                cmd.ExecuteNonQuery();

                con.Close();


                fillgrid();
            }
        }
    }
}