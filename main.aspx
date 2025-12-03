<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="main.aspx.cs" Inherits="lojaRoupasOnline.main" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <p>Você tem conta? Se não, crie:</p>
            <br />
            <asp:Button ID="btnRedirecionarSignup" runat="server" Text="redirecionar" OnClick="btnRedirecionarSignup_Click" />
            <br />
            <p>Se já tiver, acesse o login</p>
            <br />
            <asp:Button ID="btnRedirecionarLogin" runat="server" Text="redirecionar" OnClick="btnRedirecionarLogin_Click" />
            <br />
            <p>Criar conta de funcionário</p>
            <br />
            <asp:Button ID="btnRedirecionarSignUpFuncionario" runat="server" Text="redirecionar" onclick="btnRedirecionarSignUpFuncionario_Click"/>
            <br />
            <p>Se é funcionário e já tem conta, clique aqui para realizar o login</p>
            <br />
            <asp:Button ID="btnRedirecionarLoginFuncionario" runat="server" Text="redirecionar" onclick="btnRedirecionarLoginFuncionario_Click"/>
        </div>
    </form>
</body>
</html>
