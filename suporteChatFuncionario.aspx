<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="suporteChatFuncionario.aspx.cs" Inherits="lojaRoupasOnline.suporteChatFuncionario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" /> 
    
    <link href="funcionarios.css" rel="stylesheet" />
    <title>Suporte | Atendimento ao Cliente</title>
</head>
<body class="appReclamacoesPage">
    <form id="form1" runat="server">

        <header class="appReclamacoesCabecalho">
            <a href="painelFuncionario.aspx" class="appBtnVoltarTopo">
                &larr; Voltar ao Painel
            </a>
            <h1>Reclamações</h1>
        </header>

        <main class="appReclamacoesContainer">
            
            <div class="appReclamacoesListaCabecalho">
                <h2>Tickets Pendentes</h2>
            </div>
            
            <div id="listaTickets" runat="server" class="appReclamacoesLista">
               
            </div>
        </main>

        <footer class="appReclamacoesFooter">
        </footer>

    </form>
</body>
</html>