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
    public partial class login : System.Web.UI.Page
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


        protected void Button1_Click(object sender, EventArgs e)
        {
            getcon();

            da = new SqlDataAdapter("SELECT * FROM Admin_tbl WHERE Email='" + txtEmail.Text + "' AND Password='" + txtPassword.Text + "'", con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                Session["admin"] = txtEmail.Text;
                Response.Redirect("admin.aspx");
            }
            else
            {
                da = new SqlDataAdapter("SELECT * FROM Register_tbl WHERE Email='" + txtEmail.Text + "' AND Password='" + txtPassword.Text + "'", con);
                ds = new DataSet();
                da.Fill(ds);

                if (ds.Tables[0].Rows.Count > 0)
                {
                    Session["Email"] = txtEmail.Text;
                    Response.Redirect("index.aspx");
                }
                else
                {
                    Label1.Text = "Invalid Email or Password";
                }
            }

            con.Close();
        }
    }
}