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
    public partial class WebForm1 : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                fillpunjabi();
                fillgujarati();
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

        void fillpunjabi()
        {
            getcon();
            da = new SqlDataAdapter("SELECT * FROM Menu_tbl WHERE FoodType='Punjabi'", con);
            ds = new DataSet();
            da.Fill(ds);
            DataList1.DataSource = ds;
            DataList1.DataBind();
            con.Close();
        }

        void fillgujarati()
        {
            getcon();
            da = new SqlDataAdapter("SELECT * FROM Menu_tbl WHERE FoodType='Gujarati'", con);
            ds = new DataSet();
            da.Fill(ds);
            DataList2.DataSource = ds;
            DataList2.DataBind();
            con.Close();
        }
    }
}
