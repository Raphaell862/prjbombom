<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="SignUpUsuario.aspx.cs" Inherits="lojaRoupasOnline.SignUpUsuario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <link href="SignUpUsuario1.css" rel="stylesheet" />
    <link href="SignUpUsuario1.css" rel="stylesheet" />
    <title>Cadastro</title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <P>ESCREVA O SEU NOME: </P>
            <asp:TextBox ID="txtUsername" runat="server"></asp:TextBox>
            <p>ESCREVA SUA QUE VAI USAR SENHA:</p>
            <asp:TextBox ID="txtSenha" runat="server"></asp:TextBox>
            <p>ESCREVA SEU NÚMERO DE TELEFONE:</p>
            <asp:TextBox ID="txtTelefone" runat="server"></asp:TextBox>
            <asp:Button ID="btnEnviar" runat="server" Text="ENVIAR" onclick="btnEnviar_Click"/>
            <asp:Button ID="btnLogar" runat="server" cssClass="btn" Text="IR PARA LOGIN" OnClick="btnLogar_Click1" />

        </div>
    </form>
</body>
</html>
