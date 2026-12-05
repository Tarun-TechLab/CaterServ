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
    public partial class adminmenu : System.Web.UI.Page
    {
        SqlConnection con;
        SqlDataAdapter da;
        DataSet ds;
        SqlCommand cmd;

        string s = ConfigurationManager.ConnectionStrings["y"].ConnectionString;
        string image = "";

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["admin"] != null)
            {
                if (!IsPostBack)
                {
                    fillgrid();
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
            txtDishName.Text = "";
            txtPrice.Text = "";
            ddlFoodType.SelectedIndex = 0;
            txtDescription.Text = "";
        }

        void imgupload()
        {
            if (FileUpload1.HasFile)
            {
                image = FileUpload1.FileName;
                FileUpload1.SaveAs(Server.MapPath("~/MenuImages/" + image));
            }
        }

        void fillgrid()
        {
            getcon();
            da = new SqlDataAdapter("SELECT * FROM Menu_tbl", con);
            ds = new DataSet();
            da.Fill(ds);
            GridView1.DataSource = ds;
            GridView1.DataBind();
            con.Close();
        }

        void filldata()
        {
            getcon();
            da = new SqlDataAdapter("SELECT * FROM Menu_tbl WHERE Id=" + ViewState["Id"], con);
            ds = new DataSet();
            da.Fill(ds);

            if (ds.Tables[0].Rows.Count > 0)
            {
                txtDishName.Text = ds.Tables[0].Rows[0]["DishName"].ToString();
                txtPrice.Text = ds.Tables[0].Rows[0]["Price"].ToString();
                ddlFoodType.SelectedValue = ds.Tables[0].Rows[0]["FoodType"].ToString();
                txtDescription.Text = ds.Tables[0].Rows[0]["Description"].ToString();
            }

            con.Close();
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (txtDishName.Text == "" || txtPrice.Text == "")
            {
                Label1.Text = "Please enter the dish name and price.";
            }
            else if (Button1.Text == "Save")
            {
                if (FileUpload1.HasFile)
                {
                    imgupload();

                    getcon();
                    cmd = new SqlCommand(
                        "INSERT INTO Menu_tbl " +
                        "(DishName, FoodType, Description, Price, Image) " +
                        "VALUES ('" +
                        txtDishName.Text + "','" +
                        ddlFoodType.SelectedValue + "','" +
                        txtDescription.Text + "','" +
                        txtPrice.Text + "','" +
                        image + "')",
                        con
                    );
                    cmd.ExecuteNonQuery();
                    con.Close();

                    fillgrid();
                    clear();
                    Label1.Text = "Dish is added.";
                }
                else
                {
                    Label1.Text = "Please choose a photo for the dish.";
                }
            }
            else
            {
                getcon();

                if (FileUpload1.HasFile)
                {
                    imgupload();

                    cmd = new SqlCommand(
                        "UPDATE Menu_tbl SET " +
                        "DishName='" + txtDishName.Text + "', " +
                        "FoodType='" + ddlFoodType.SelectedValue + "', " +
                        "Description='" + txtDescription.Text + "', " +
                        "Price='" + txtPrice.Text + "', " +
                        "Image='" + image + "' " +
                        "WHERE Id=" + ViewState["Id"],
                        con
                    );
                }
                else
                {
                    cmd = new SqlCommand(
                        "UPDATE Menu_tbl SET " +
                        "DishName='" + txtDishName.Text + "', " +
                        "FoodType='" + ddlFoodType.SelectedValue + "', " +
                        "Description='" + txtDescription.Text + "', " +
                        "Price='" + txtPrice.Text + "' " +
                        "WHERE Id=" + ViewState["Id"],
                        con
                    );
                }

                cmd.ExecuteNonQuery();
                con.Close();

                fillgrid();
                clear();
                Button1.Text = "Save";
                Label1.Text = "Dish is updated.";
            }
        }

        protected void GridView1_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "cmd_edt")
            {
                int id = Convert.ToInt32(e.CommandArgument);
                ViewState["Id"] = id;
                Button1.Text = "Update";
                Label1.Text = "";
                filldata();
            }
            else if (e.CommandName == "cmd_del")
            {
                getcon();
                cmd = new SqlCommand("DELETE FROM Menu_tbl WHERE Id=" + e.CommandArgument, con);
                cmd.ExecuteNonQuery();
                con.Close();

                fillgrid();
                Label1.Text = "Dish is removed.";
            }
        }
    }
}