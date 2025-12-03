<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="signUpFuncionario.aspx.cs" Inherits="lojaRoupasOnline.signUpFuncionario" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Cadastro de Funcionário</title>
    <link href="SignUpFuncionario.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <p>ESCREVA O SEU NOME:</p>
            <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>

            <p>ESCREVA SUA SENHA:</p>
            <asp:TextBox ID="txtSenha" runat="server" TextMode="Password"></asp:TextBox>

            <asp:Button ID="btnEnviar" runat="server" Text="CADASTRAR-SE" OnClick="btnEnviar_Click" />
            <asp:Button ID="Button1" runat="server" Text="IR PARA LOGIN" OnClick="Button1_Click" />
        </div>
    </form>
</body>
</html>