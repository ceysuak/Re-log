
<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddRecipe.aspx.cs" Inherits="Re_log.AddRecipe" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Add Recipe</title>

    <style>
        body {
            background-color: #f5f5f0;
            font-family: Arial, sans-serif;
            padding: 30px;
        }

        .recipe-form {
            background-color: white;
            width: 400px;
            margin: auto;
            padding: 25px;
            border-radius: 12px;
            box-shadow: 0 3px 10px rgba(0,0,0,0.1);
        }

        h2 {
            color: #355e3b;
            text-align: center;
        }

        .field {
            margin-bottom: 15px;
        }

        .field label {
            display: block;
            margin-bottom: 6px;
            color: #444;
        }

        .textbox {
            width: 100%;
            padding: 9px;
            border: 1px solid #ccc;
            border-radius: 6px;
            box-sizing: border-box;
            font-family: Arial, sans-serif;
        }

        .add-button {
            background-color: #355e3b;
            color: white;
            padding: 11px;
            width: 100%;
            border: none;
            border-radius: 6px;
            cursor: pointer;
            font-size: 15px;
        }

        .add-button:hover {
            background-color: #26452b;
        }
    </style>
</head>

<body>
    <form id="form1" runat="server">

        <div class="recipe-form">

            <h2>Add a New Recipe</h2>

            <div class="field">
                <asp:Label ID="lblrecipename" runat="server"
                    Text="Recipe Name:"></asp:Label>

                <asp:TextBox ID="recipeName" runat="server"
                    CssClass="textbox"></asp:TextBox>
            </div>

            <div class="field">
                <asp:Label ID="Label2" runat="server"
                    Text="Category:"></asp:Label>

                <asp:TextBox ID="categoryName" runat="server"
                    CssClass="textbox"></asp:TextBox>
            </div>

            <div class="field">
                <asp:Label ID="Label3" runat="server"
                    Text="Servings:"></asp:Label>

                <asp:TextBox ID="ServingNo" runat="server"
                    TextMode="Number" CssClass="textbox"></asp:TextBox>
            </div>

            <div class="field">
                <asp:Label ID="Label4" runat="server"
                    Text="Cook Time (minutes):"></asp:Label>

                <asp:TextBox ID="cooktime" runat="server"
                    TextMode="Number" CssClass="textbox"></asp:TextBox>
            </div>

            <div class="field">
                <asp:Label ID="Label6" runat="server"
                    Text="Ingredients:"></asp:Label>

                <asp:TextBox ID="ingredients" runat="server"
                    TextMode="MultiLine" Rows="4"
                    CssClass="textbox"></asp:TextBox>
            </div>

            <div class="field">
                <asp:Label ID="Label5" runat="server"
                    Text="Instructions:"></asp:Label>

                <asp:TextBox ID="instruction" runat="server"
                    TextMode="MultiLine" Rows="5"
                    CssClass="textbox"></asp:TextBox>
            </div>

            <asp:Button ID="addBtn" runat="server"
                Text="Add Recipe"
                CssClass="add-button"
                OnClick="addBtn_Click" />

        </div>

    </form>
</body>
</html>
