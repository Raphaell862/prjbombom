<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="chatFuncionario.aspx.cs" Inherits="lojaRoupasOnline.chatFuncionario" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <link href="funcionarios.css" rel="stylesheet" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <main class="chat-container">

    <header class="chat-header">
        <div class="info-cliente">
        </div>

        <asp:Button ID="btnVoltar" runat="server" Text="Voltar"
            CssClass="btn btn-back" OnClick="btnVoltar_Click" />
    </header>

    <div class="caixaMensagem">
        
        <div class="caixaMensagem1" id="MensagensDiv" runat="server"></div>

        <br />

        <div class="caixaMensagem2">
            <asp:TextBox ID="txtMensagem" runat="server" Width="250px"></asp:TextBox>
            <asp:FileUpload ID="fileImagem" runat="server" />

            <asp:Button ID="btnEnviar" runat="server" Text="Enviar"
                CssClass="btn btn-send" OnClick="btnEnviar_Click" />
        </div>

    </div>
    <footer class="chat-footer">
        <asp:Button ID="btnEncerrar" runat="server" Text="Encerrar Reclamação"
            CssClass="btn btn-cancel" OnClick="btnEncerrar_Click" />
    </footer>

</main>
        </form>
</body>
</html>
