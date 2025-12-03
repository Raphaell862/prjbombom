<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="paginaCompras.aspx.cs" Inherits="lojaRoupasOnline.paginaCompras" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Endereço de Envio</title>
        <link href="cssPrincipal1.css" rel="stylesheet" />

    <style>
        body { font-family: Arial; background: #f4f4f4; margin: 0; padding: 0; }
        .box {
            background: white;
            width: 400px;
            margin: 40px auto;
            padding: 20px;
            border-radius: 6px;
        }

        label { display: block; margin-top: 12px; font-weight: bold; }
        input { width: 100%; padding: 10px; margin-top: 5px; border-radius: 5px; border: 1px solid #ccc; }

        .btn {
            width: 100%;
            padding: 14px;
            background: #4e6b52;
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            margin-top: 20px;
            font-size: 16px;
        }

        .btn:hover { background: #3d5540; }
    </style>
</head>

<body>
<form id="form1" runat="server">

    <div class="box">
        <h2>Endereço de Entrega</h2>

    <asp:TextBox ID="txtEndereco" runat="server"></asp:TextBox>
    <asp:Label ID="lblMsg" runat="server" Text=""></asp:Label>
        <asp:Button ID="btnSalvar" runat="server" Text="CONTINUAR"
            CssClass="btn" OnClick="btnSalvar_Click" />
    </div>

</form>
</body>
</html>
