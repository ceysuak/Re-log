
using System;
using System.Data;
using System.Data.SqlClient;
using System.Configuration;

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
            string cs = ConfigurationManager
                .ConnectionStrings["RecipeDB"].ConnectionString;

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

        protected void Button1_Click(object sender, EventArgs e)
        {

            lblRedirect.Text = "Redirecting to Recipe  Adding Page...";

            Response.AddHeader("REFRESH", "2;URL=AddRecipe.aspx");
        }
    }
}
