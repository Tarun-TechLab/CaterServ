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
    public partial class hotel : System.Web.UI.Page
    {

        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;


        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;


        protected void Page_Load(object sender, EventArgs e)
        {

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
            txtHotelName.Text = "";

            txtOwnerName.Text = "";

            txtEmail.Text = "";

            txtMobile.Text = "";

            txtAddress.Text = "";

            txtCity.Text = "";

            ddlHotelType.SelectedIndex = 0;

            txtDescription.Text = "";
        }


        protected void Button1_Click(object sender, EventArgs e)
        {
            string image = "";

            if (FileUpload1.HasFile)
            {
                image = FileUpload1.FileName;

                FileUpload1.SaveAs(
                    Server.MapPath("~/HotelImages/" + image)
                );
            }


            getcon();


            cmd = new SqlCommand(
                "INSERT INTO Hotel_tbl " +
                "(HotelName, OwnerName, Email, Mobile, Address, City, HotelType, Description, Image) " +
                "VALUES ('" +
                txtHotelName.Text + "','" +
                txtOwnerName.Text + "','" +
                txtEmail.Text + "','" +
                txtMobile.Text + "','" +
                txtAddress.Text + "','" +
                txtCity.Text + "','" +
                ddlHotelType.SelectedValue + "','" +
                txtDescription.Text + "','" +
                image + "')",
                con
            );


            cmd.ExecuteNonQuery();

            con.Close();


            clear();
        }
    }
}