<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AddRecipe.aspx.cs" Inherits="Re_log.AddRecipe" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <asp:Label ID="lblrecipename" runat="server" Text="Recipe Name:"></asp:Label>
            <asp:TextBox ID="recipeName" runat="server"></asp:TextBox>
        </div>
        <asp:Label ID="Label2" runat="server" Text="Category"></asp:Label>
        <asp:TextBox ID="categoryName" runat="server"></asp:TextBox>
        <p>
            <asp:Label ID="Label3" runat="server" Text="Serving:"></asp:Label>
            <asp:TextBox ID="ServingNo" runat="server" OnTextChanged="ServingNo_TextChanged" TextMode="Number"></asp:TextBox>
        </p>
        <asp:Label ID="Label4" runat="server" Text="Cook Time:"></asp:Label>
        <asp:TextBox ID="cooktime" runat="server" TextMode="Number"></asp:TextBox>
        <p>
            <asp:Label ID="Label5" runat="server" Text="Instruction:"></asp:Label>
            <asp:TextBox ID="instruction" runat="server" Height="82px" TextMode="MultiLine" Width="312px"></asp:TextBox>
        </p>
        <asp:Button ID="addBtn" runat="server" Text="Add" />
    </form>
</body>
</html>
