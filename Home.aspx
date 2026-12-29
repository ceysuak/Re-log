
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Re_log.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Recipe Blog</title>

    <style>
        body {
            background-color: #f5f5f0;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 30px;
        }

        h1 {
            text-align: center;
            color: #355e3b;
            margin-bottom: 30px;
        }

        .recipe-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 20px;
        }

        .recipe-card {
            background-color: white;
            width: 280px;
            padding: 20px;
            border-radius: 12px;
            border: 1px solid #ddd;
            box-shadow: 0 3px 8px rgba(0,0,0,0.08);
        }

        .recipe-card h3 {
            color: #355e3b;
            font-size: 21px;
            margin-top: 0;
            border-bottom: 2px solid #dce8dc;
            padding-bottom: 10px;
        }

        .recipe-card p {
            color: #555;
            font-size: 14px;
            line-height: 1.6;
        }

        .recipe-card strong {
            color: #333;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <h1>My Recipe Blog</h1>

        <div class="recipe-container">

            <asp:Repeater ID="Repeater1" runat="server">
                <ItemTemplate>

                    <div class="recipe-card">

                        <h3><%# Eval("recipe_name") %></h3>

                        <p><strong>Category:</strong>
                            <%# Eval("category_name") %>
                        </p>

                        <p><strong>Servings:</strong>
                            <%# Eval("servings") %>
                        </p>

                        <p><strong>Preparation Time:</strong>
                            <%# Eval("prep_time") %> min
                        </p>

                        <p><strong>Instructions:</strong>
                            <%# Eval("instructions") %>
                        </p>

                    </div>

                </ItemTemplate>
            </asp:Repeater>
        </div>
        <div>
            <asp:Button ID="Button1" runat="server" OnClick="Button1_Click" style="height: 35px" Text="Add Recipe" />
            <asp:Button ID="Button3" runat="server" Text="Delete Recipe" />
            <asp:Button ID="Button4" runat="server" Text="Update Recipe" />
        </div>

        <asp:Label ID="lblRedirect" runat="server"></asp:Label>

    </form>
</body>
</html>
