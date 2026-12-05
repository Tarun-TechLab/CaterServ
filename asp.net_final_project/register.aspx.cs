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
    public partial class register : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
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
            txtName.Text = "";
            txtEmail.Text = "";
            txtMobile.Text = "";
            txtPassword.Text = "";
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (txtName.Text == "" || txtEmail.Text == "" || txtMobile.Text == "" || txtPassword.Text == "")
            {
                Label1.Text = "Please fill all the details.";
            }
            else
            {
                getcon();
                cmd = new SqlCommand("SELECT COUNT(*) FROM Register_tbl WHERE Email='" + txtEmail.Text + "'", con);
                int i = Convert.ToInt32(cmd.ExecuteScalar());

                if (i > 0)
                {
                    con.Close();
                    Label1.Text = "This email is already registered. Please login.";
                }
                else
                {
                    cmd = new SqlCommand(
                        "INSERT INTO Register_tbl " +
                        "(Name, Email, Mobile, Password) " +
                        "VALUES ('" +
                        txtName.Text + "','" +
                        txtEmail.Text + "','" +
                        txtMobile.Text + "','" +
                        txtPassword.Text + "')",
                        con
                    );
                    cmd.ExecuteNonQuery();
                    con.Close();

                    clear();
                    Response.Redirect("login.aspx");
                }
            }
        }
    }
}
