<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="loginFuncionario.aspx.cs" Inherits="lojaRoupasOnline.loginFuncionario" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Login Funcionário</title>
    <link href="loginFuncionario1.css" rel="stylesheet" />
</head>

<body>
    <form id="form1" runat="server">
        <div>

            <p>DIGITE SEU NOME:</p>
            <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>

            <p>DIGITE SUA SENHA:</p>
            <asp:TextBox ID="txtSenha" runat="server" TextMode="Password"></asp:TextBox>
            
            <asp:Button ID="Button1" runat="server" Text="Entrar" OnClick="Button1_Click" />
            <asp:Button ID="Button2" runat="server" Text="Cadastrar-se" OnClick="Button2_Click" style="margin-top: 20px" />

        </div>
    </form>
</body>
</html>