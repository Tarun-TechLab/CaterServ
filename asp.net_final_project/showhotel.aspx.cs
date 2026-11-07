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
//    public partial class showhotel : System.Web.UI.Page
//    {

//        SqlConnection con;
//        SqlDataAdapter da;
//        DataSet ds;
//        SqlCommand cmd;


//        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;


//        protected void Page_Load(object sender, EventArgs e)
//        {
//            filldata();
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


//        // DISPLAY HOTEL DATA
//        void filldata()
//        {
//            getcon();


//            da = new SqlDataAdapter(
//                "SELECT HotelName, OwnerName, HotelType, Image FROM Hotel_tbl",
//                con
//            );


//            ds = new DataSet();

//            da.Fill(ds);


//            Repeater1.DataSource = ds;

//            Repeater1.DataBind();


//            con.Close();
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
    public partial class showhotel : System.Web.UI.Page
    {

        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;


        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;


        protected void Page_Load(object sender, EventArgs e)
        {
            filldata();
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


        // DISPLAY HOTEL DATA
        void filldata()
        {
            getcon();


            da = new SqlDataAdapter(
                "SELECT HotelName, OwnerName, HotelType, Image FROM Hotel_tbl",
                con
            );


            ds = new DataSet();

            da.Fill(ds);


            GridView1.DataSource = ds;

            GridView1.DataBind();


            con.Close();
        }

    }
}