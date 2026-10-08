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
            txtName.Text = "";

            txtEmail.Text = "";

            txtMobile.Text = "";

            txtPassword.Text = "";
        }


        // DISPLAY DATA IN GRIDVIEW
        void fillgrid()
        {
            getcon();

            da = new SqlDataAdapter(
                "SELECT * FROM Register_tbl",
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
                "SELECT * FROM Register_tbl WHERE Id=" +
                ViewState["Id"],
                con
            );

            ds = new DataSet();

            da.Fill(ds);


            if (ds.Tables[0].Rows.Count > 0)
            {
                txtName.Text =
                    ds.Tables[0].Rows[0]["Name"].ToString();

                txtEmail.Text =
                    ds.Tables[0].Rows[0]["Email"].ToString();

                txtMobile.Text =
                    ds.Tables[0].Rows[0]["Mobile"].ToString();

                txtPassword.Text =
                    ds.Tables[0].Rows[0]["Password"].ToString();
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


                fillgrid();

                clear();
            }


            // UPDATE
            else
            {
                getcon();


                cmd = new SqlCommand(
                    "UPDATE Register_tbl SET " +
                    "Name='" + txtName.Text + "', " +
                    "Email='" + txtEmail.Text + "', " +
                    "Mobile='" + txtMobile.Text + "', " +
                    "Password='" + txtPassword.Text + "' " +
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
                    "DELETE FROM Register_tbl WHERE Id=" +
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