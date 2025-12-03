<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="carrinho.aspx.cs" Inherits="lojaRoupasOnline.carrinho3" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="carrinho.css" rel="stylesheet" />
        <link href="cssPrincipal1.css" rel="stylesheet" />

    <title>Carrinho de Compras</title>

<style>
.produtoCarrinho {
    display: flex;
    justify-content: space-between;
    align-items: center;
    padding: 10px;
    border-bottom: 1px solid #ccc;
}

.produtoCarrinho span {
    width: 20%;
}

.produtoCarrinho button {
    padding: 5px 10px;
    cursor: pointer;
}

.cabecalhoCarrinho {
    font-weight: bold;
    display: flex;
    justify-content: space-between;
    padding: 10px;
    border-bottom: 2px solid black;
}

#btnVoltar {
    margin-top: 20px;
    padding: 8px 15px;
    cursor: pointer;
}
</style>

        
        
</head>
<body>
    <form id = "form1" runat = "server" >
        <h2 > Carrinho de Compras</h2>

        <!-- Mensagem de erro geral -->

        <div class= "cabecalhoCarrinho" >
         <span> Produto </ span >
         <span>  Quantidade </ span >
         <span>  Preço </ span >
            
        </ div >
      
        <asp:Label ID="lblTotal" runat="server" Text="Label"></asp:Label>
        <br />
  

        <asp:Label ID = "lblMensagemErro" runat="server" ForeColor="Red"></asp:Label >

        <asp:Repeater ID = "repeaterCarrinho" runat="server">
            <ItemTemplate>
                 <div class= "produtoCarrinho" >
                    <span ><%# Eval("nome_modelo_prod") %></span>
                    <span ><%# Eval("quantidade") %></span>
                 <span >R$ <%# Eval("preco") %></span>
                <!--    <span >R$ <%# (Convert.ToDecimal(Eval("preco")) * Convert.ToInt32(Eval("quantidade"))).ToString("N2") %></span>-->
                    <asp:Button ID = "btnRemover" runat="server" Text="Remover"
                                CommandArgument='<%# Eval("ID_prod") %>'
                                OnClick="RemoverItem" />
                </div>
            </ItemTemplate>
        </asp:Repeater >
        <asp:Label ID="lblVazio" runat="server" Text=""></asp:Label>
        <asp:Button ID = "btnVoltar" runat="server" Text="Voltar" OnClick="VoltarPagina" />
        <asp:Button ID="btnRedirecionar" runat="server" Text="COMPRAR" OnClick="btnRedirecionar_Click" />
    </form>
</body>
</html>