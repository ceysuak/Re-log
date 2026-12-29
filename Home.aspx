
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="Re_log.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>My Recipe Blog</title>

    <style>
        body {
            background-color: #f5f5f0;
            font-family: Arial, sans-serif;
            margin: 0;
            padding: 30px;
        }

        .header {
            text-align: center;
            color: #355e3b;
            margin-bottom: 30px;
        }

        .category-buttons {
            text-align: center;
            margin-bottom: 25px;
        }

        .category-buttons input {
            padding: 10px 18px;
            margin: 5px;
            border: none;
            border-radius: 6px;
            background-color: #355e3b;
            color: white;
            cursor: pointer;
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

        .recipe-button {
            padding: 9px 14px;
            margin: 5px 3px 0 0;
            border: none;
            border-radius: 5px;
            cursor: pointer;
        }

        .delete-button {
            background-color: #d9534f;
            color: white;
        }

        .update-button {
            background-color: #355e3b;
            color: white;
        }

        .add-button {
            display: block;
            margin: 30px auto;
            padding: 12px 25px;
            background-color: #355e3b;
            color: white;
            border: none;
            border-radius: 6px;
            cursor: pointer;
        }

        .message {
            display: block;
            text-align: center;
            margin: 15px;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <h1 class="header">My Recipe Blog</h1>

        <div class="category-buttons">

            <asp:Button ID="btnAll" runat="server"
                Text="All Recipes" OnClick="Category_Click" />

            <asp:Button ID="btnBreakfast" runat="server"
                Text="Breakfast" OnClick="Category_Click" />

            <asp:Button ID="btnLunch" runat="server"
                Text="Lunch" OnClick="Category_Click" />

            <asp:Button ID="btnDinner" runat="server"
                Text="Dinner" OnClick="Category_Click" />

            <asp:Button ID="btnDessert" runat="server"
                Text="Dessert" OnClick="Category_Click" />

        </div>

        <asp:Label ID="lblRedirect" runat="server"
            CssClass="message" ForeColor="Green"></asp:Label>

        <div class="recipe-container">

            <asp:Repeater ID="Repeater1" runat="server"
                OnItemCommand="Repeater1_ItemCommand">

                <ItemTemplate>

                    <div class="recipe-card">

                        <h3><%# Eval("recipe_name") %></h3>

                        <p>
                            <strong>Category:</strong>
                            <%# Eval("category_name") %>
                        </p>

                        <p>
                            <strong>Servings:</strong>
                            <%# Eval("servings") %>
                        </p>

                        <p>
                            <strong>Preparation Time:</strong>
                            <%# Eval("prep_time") %> minutes
                        </p>

                        <p>
                            <strong>Ingredients:</strong>
                            <%# Eval("ingredients") %>
                        </p>

                        <p>
                            <strong>Instructions:</strong>
                            <%# Eval("instructions") %>
                        </p>

                        <asp:Button ID="btnDelete" runat="server"
                            Text="Delete"
                            CssClass="recipe-button delete-button"
                            CommandName="DeleteRecipe"
                            CommandArgument='<%# Eval("recipe_id") %>'
                            OnClientClick="return confirm('Are you sure you want to delete this recipe?');" />

                        <asp:Button ID="btnUpdate" runat="server"
                            Text="Update"
                            CssClass="recipe-button update-button"
                            CommandName="UpdateRecipe"
                            CommandArgument='<%# Eval("recipe_id") %>' />

                    </div>

                </ItemTemplate>

            </asp:Repeater>

        </div>

        <asp:Button ID="Button1" runat="server"
            Text="Add Recipe"
            CssClass="add-button"
            OnClick="Button1_Click" />

    </form>
</body>
</html>
