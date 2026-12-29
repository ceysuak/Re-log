using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Re_log
{
    public partial class AddRecipe : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void ServingNo_TextChanged(object sender, EventArgs e)
        {

        }





        protected void addBtn_Click(object sender, EventArgs e)
        {
            try
            {
                string cs = ConfigurationManager
                    .ConnectionStrings["RecipeDB"].ConnectionString;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = @"INSERT INTO Recipes
            (recipe_name, category_name, ingredients,
             instructions, prep_time, servings)
            VALUES
            (@name, @category, @ingredients,
             @instruction, @cooktime, @servings)";

                    SqlCommand cmd = new SqlCommand(query, con);

                    cmd.Parameters.AddWithValue("@name", recipeName.Text);
                    cmd.Parameters.AddWithValue("@category", categoryName.Text);
                    cmd.Parameters.AddWithValue("@ingredients", ingredients.Text);
                    cmd.Parameters.AddWithValue("@instruction", instruction.Text);
                    cmd.Parameters.Add("@cooktime", SqlDbType.Int).Value = Convert.ToInt32(cooktime.Text);
                    cmd.Parameters.Add("@servings", SqlDbType.Int).Value = Convert.ToInt32(ServingNo.Text);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                Response.Redirect("Home.aspx");
            }
            catch (Exception ex)
            {
                Response.Write("Error: " + ex.Message);
            }
        }

    }
}