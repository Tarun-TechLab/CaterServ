using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace asp.net_final_project
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] != null)
            {
                lnkAccount.Text = "Admin Panel";
                lnkLog.Text = "Logout";
            }
            else if (Session["Email"] != null)
            {
                lnkAccount.Text = "My Profile";
                lnkLog.Text = "Logout";
            }
            else
            {
                lnkAccount.Text = "Register";
                lnkLog.Text = "Login";
            }
        }
        protected void lnkLog_Click(object sender, EventArgs e)
        {
            if (lnkLog.Text == "Login")
            {
                Response.Redirect("login.aspx");
            }
            else
            {
                Session["admin"] = null;
                Session["Email"] = null;
                Response.Redirect("index.aspx");
            }
        }
        protected void lnkAccount_Click(object sender, EventArgs e)
        {
            if (lnkAccount.Text == "Admin Panel")
            {
                Response.Redirect("admin.aspx");
            }
            else if (lnkAccount.Text == "My Profile")
            {
                Response.Redirect("profile.aspx");
            }
            else
            {
                Response.Redirect("register.aspx");
            }
        }
    }
}