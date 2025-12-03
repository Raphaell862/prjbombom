<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="painelFuncionario.aspx.cs" Inherits="lojaRoupasOnline.painelFuncionarioaspx" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link href="funcionarios.css" rel="stylesheet" />
    <title></title>
</head>
<body class="body-funcionario">

    <form id="formFuncionario" runat="server">

        <header class="painel-header">
            <div class="header-info">
                &nbsp;<asp:Label ID="lblNomeFuncionario" runat="server" />
                <asp:Label ID="lblIdFuncionario" runat="server" />
            </div>
        </header>

        <main class="painel-main">
            <ul class="painel-lista-botoes">

                <li><asp:Button ID="btnAbrirChamados" CssClass="painel-botao" Text="Cadastrar Produtos" runat="server" OnClick="btnAbrirChamados_Click" /></li>

                <li><asp:Button ID="btnAtenderReclamacoes" CssClass="painel-botao" Text="Atender Reclamações" runat="server" OnClick="btnAtenderReclamacoes_Click" /></li>

                <li><asp:Button ID="btnMensagens" CssClass="painel-botao" Text="Editar Produtos" runat="server" OnClick="btnMensagens_Click" /></li>

                <li><asp:Button ID="btnSair" CssClass="painel-botao" Text="Sair" runat="server" OnClick="btnSair_Click" /></li>

            </ul>
        </main>

    </form>

</body>

</html>
