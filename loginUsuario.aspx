<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="loginUsuario.aspx.cs" Inherits="lojaRoupasOnline.loginUsuario" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login Usuário</title>
    <link href="loginUsuario1.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-box">
            <h2>LOGIN USUÁRIO</h2>

            <p>DIGITE SEU USERNAME:</p>
            <asp:TextBox ID="txtUsername" runat="server" CssClass="input-field"></asp:TextBox>

            <p>DIGITE SUA SENHA:</p>
            <asp:TextBox ID="txtSenha" runat="server" TextMode="Password" CssClass="input-field"></asp:TextBox>

            <asp:Button ID="BtnEnviar" runat="server" Text="ENTRAR" CssClass="btn" OnClick="BtnEnviar_Click" />
            <asp:Button ID="Button2" runat="server" Text="CADASTRAR" CssClass="btn" OnClick="Button2_Click" />
        </div>
    </form>
</body>
</html>
