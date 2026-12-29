using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

using System.Configuration;
using System.Data.SqlClient;
using System.Security.Cryptography;

namespace Re_log
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void registerBtn_Click(object sender, EventArgs e)
        {
            string username = userName.Text.Trim();
            string email = userEmail.Text.Trim();
            string password = userPassword.Text;
            string cs = ConfigurationManager
.ConnectionStrings["RecipeDB"].ConnectionString;
            if (username == "" || email == "" || password == "")
            {
                lblMessage.ForeColor = System.Drawing.Color.Red;
                lblMessage.Text = "Please fill in all fields.";
                return;
            }

                using (SqlConnection con = new SqlConnection(cs))
                {
                    con.Open();

                string query = @"INSERT INTO Users
    (Username, Email, PasswordHash)
    VALUES (@username, @email, @password)";

                using (SqlCommand cmd = new SqlCommand(query, con))
                    {
                        cmd.Parameters.AddWithValue("@username", username);
                        cmd.Parameters.AddWithValue("@email", email);
                        cmd.Parameters.AddWithValue("@password", password);

                        cmd.ExecuteNonQuery();
                    }
                }
            

            lblMessage.ForeColor = System.Drawing.Color.Green;
            lblMessage.Text = "Registration successful! Redirecting to homepage...";

            Response.AddHeader("REFRESH", "2;URL=Home.aspx");

        }
    }
}