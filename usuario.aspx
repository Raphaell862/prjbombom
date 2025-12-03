<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="EditarCliente.aspx.cs" Inherits="lojaRoupasOnline.EditarCliente" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Editar Dados do Cliente</title>
    <link href="loginUsuario1.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>EDITAR DADOS</h2>

            <p>Username:</p>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="input-field"></asp:TextBox>

            <p>Senha:</p>
            <asp:TextBox ID="txtSenha" runat="server" TextMode="Password" CssClass="input-field"></asp:TextBox>

            <p>Telefone:</p>
            <asp:TextBox ID="txtNumero" runat="server" CssClass="input-field"></asp:TextBox>

            <asp:Button ID="btnAtualizar" runat="server" Text="Atualizar" CssClass="btn" OnClick="btnAtualizar_Click" />
            <asp:Button ID="Button2" runat="server" CssClass="btn" Text="Sair" OnClick="Button2_Click" />
        </div>
    </form>
</body>
</html>
