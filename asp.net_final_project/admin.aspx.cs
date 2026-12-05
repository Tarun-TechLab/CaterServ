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
    public partial class admin : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] != null)
            {
                if (!IsPostBack)
                {
                    lblAdmin.Text = "Welcome: " + Session["admin"];
                    fillcounts();
                    fillgrid();
                    fillusers();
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
            ViewState["Id"] = null;
            lblTicket.Text = "None selected";
            ddlStatus.SelectedIndex = 0;
            txtEstTime.Text = "";
            txtNote.Text = "";
        }

        void fillcounts()
        {
            getcon();

            cmd = new SqlCommand("SELECT COUNT(*) FROM Register_tbl", con);
            int users = Convert.ToInt32(cmd.ExecuteScalar());
            lblUsers.Text = users.ToString();

            cmd = new SqlCommand("SELECT COUNT(*) FROM Booking_tbl", con);
            int bookings = Convert.ToInt32(cmd.ExecuteScalar());
            lblBookings.Text = bookings.ToString();

            cmd = new SqlCommand("SELECT COUNT(*) FROM Booking_tbl WHERE Status='Pending'", con);
            int pending = Convert.ToInt32(cmd.ExecuteScalar());
            lblPending.Text = pending.ToString();

            cmd = new SqlCommand("SELECT COUNT(*) FROM Booking_tbl WHERE Status='In Process'", con);
            int process = Convert.ToInt32(cmd.ExecuteScalar());
            lblProcess.Text = process.ToString();

            cmd = new SqlCommand("SELECT COUNT(*) FROM Booking_tbl WHERE Status='Confirmed'", con);
            int confirmed = Convert.ToInt32(cmd.ExecuteScalar());
            lblConfirmed.Text = confirmed.ToString();

            cmd = new SqlCommand("SELECT COUNT(*) FROM Booking_tbl WHERE Status='Denied'", con);
            int denied = Convert.ToInt32(cmd.ExecuteScalar());
            lblDenied.Text = denied.ToString();

            cmd = new SqlCommand("SELECT COUNT(*) FROM Menu_tbl", con);
            int dishes = Convert.ToInt32(cmd.ExecuteScalar());
            lblDishes.Text = dishes.ToString();

            da = new SqlDataAdapter("SELECT * FROM Booking_tbl WHERE Status='Confirmed'", con);
            ds = new DataSet();
            da.Fill(ds);

            int total = 0;

            foreach (DataRow row in ds.Tables[0].Rows)
            {
                total += Convert.ToInt32(row["Total"]);
            }

            lblRevenue.Text = total.ToString();

            con.Close();
        }

        void fillgrid()
        {
            getcon();

            if (ddlFilter.SelectedValue == "All")
            {
                da = new SqlDataAdapter("SELECT * FROM Booking_tbl", con);
            }
            else
            {
                da = new SqlDataAdapter("SELECT * FROM Booking_tbl WHERE Status='" + ddlFilter.SelectedValue + "'", con);
            }

            ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
            con.Close();
        }

        void fillusers()
        {
            getcon();
            da = new SqlDataAdapter("SELECT * FROM Register_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            GridView2.DataSource = ds;
            GridView2.DataBind();
            con.Close();
        }

        void filldata()
        {
            getcon();
            da = new SqlDataAdapter("SELECT * FROM Booking_tbl WHERE Id=" + ViewState["Id"], con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                lblTicket.Text = "No. " + ds.Tables[0].Rows[0]["Id"].ToString();
                ddlStatus.SelectedValue = ds.Tables[0].Rows[0]["Status"].ToString();
                txtEstTime.Text = ds.Tables[0].Rows[0]["EstTime"].ToString();
                txtNote.Text = ds.Tables[0].Rows[0]["Note"].ToString();
            }

            con.Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (ViewState["Id"] != null)
            {
                getcon();
                cmd = new SqlCommand(
                    "UPDATE Booking_tbl SET " +
                    "Status='" + ddlStatus.SelectedValue + "', " +
                    "EstTime='" + txtEstTime.Text + "', " +
                    "Note='" + txtNote.Text + "' " +
                    "WHERE Id=" + ViewState["Id"],
                    con
                );
                cmd.ExecuteNonQuery();
                con.Close();

                Label1.Text = "Ticket " + ViewState["Id"] + " is updated.";
                clear();
                fillcounts();
                fillgrid();
            }
            else
            {
                Label1.Text = "Click Edit on a ticket first.";
            }
        }

        protected void ddlFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "cmd_edt")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["Id"] = id;
                Label1.Text = "";
                filldata();
            }
            else if (e.CommandName == "cmd_app")
            {
                getcon();
                cmd = new SqlCommand("UPDATE Booking_tbl SET Status='Confirmed' WHERE Id=" + e.CommandArgument, con);
                cmd.ExecuteNonQuery();
                con.Close();

                Label1.Text = "Ticket " + e.CommandArgument + " is approved.";
                fillcounts();
                fillgrid();
            }
        }
    }
}