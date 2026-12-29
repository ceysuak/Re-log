
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;
using System.Web.UI.WebControls;

namespace Re_log
{
    public partial class Home : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                LoadRecipes();
            }
        }

        private void LoadRecipes()
        {
            string cs = ConfigurationManager.ConnectionStrings["RecipeDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Recipes";

                SqlDataAdapter da = new SqlDataAdapter(query, con);
                DataTable dt = new DataTable();

                da.Fill(dt);

                Repeater1.DataSource = dt;
                Repeater1.DataBind();
            }
        }

        private void FilterRecipes(string category)
        {
            string cs = ConfigurationManager.ConnectionStrings["RecipeDB"].ConnectionString;

            using (SqlConnection con = new SqlConnection(cs))
            {
                string query = "SELECT * FROM Recipes WHERE category_name = @category";

                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@category", category);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();

                da.Fill(dt);

                Repeater1.DataSource = dt;
                Repeater1.DataBind();
            }
        }

        protected void Category_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;

            if (btn.ID == "btnAll")
            {
                LoadRecipes();
            }
            else
            {
                FilterRecipes(btn.Text);
            }
        }

        protected void Repeater1_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            if (e.CommandName == "DeleteRecipe")
            {
                int id = Convert.ToInt32(e.CommandArgument);

                string cs = ConfigurationManager.ConnectionStrings["RecipeDB"].ConnectionString;

                using (SqlConnection con = new SqlConnection(cs))
                {
                    string query = "DELETE FROM Recipes WHERE recipe_id = @id";

                    SqlCommand cmd = new SqlCommand(query, con);
                    cmd.Parameters.AddWithValue("@id", id);

                    con.Open();
                    cmd.ExecuteNonQuery();
                }

                lblRedirect.Text = "Recipe deleted successfully!";

                LoadRecipes();
            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("AddRecipe.aspx");
        }
    }
}
