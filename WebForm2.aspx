<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="WebForm2.aspx.cs" Inherits="lojaRoupasOnline.WebForm2" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Inserir Produtos</title>

    <style>
        body {
            font-family: Arial;
            background-color: #f5f5f5;
        }
        .container {
            width: 400px;
            margin: auto;
            background: white;
            padding: 20px;
            border-radius: 10px;
            margin-top: 40px;
            box-shadow: 0 0 10px #ccc;
        }
        .container input, 
        .container select {
            width: 100%;
            padding: 8px;
            margin: 6px 0 15px 0;
        }
        .btn {
            background-color: #4CAF50;
            color: white;
            padding: 10px;
            width: 100%;
            border: none;
            cursor: pointer;
        }
    </style>

</head>
<body>
    <form id="form1" runat="server">
        <div class="container">

            <h2>Adicionar Produto</h2>

            <label>Nome do Modelo</label>
            <asp:TextBox ID="txtNome" runat="server" />

            <label>Descrição</label>
            <asp:TextBox ID="txtDescricao" runat="server" />

            <label>Estoque</label>
            <asp:TextBox ID="txtEstoque" runat="server" />

            <label>Preço</label>
            <asp:TextBox ID="txtPreco" runat="server" />

            <label>Categoria M/F</label>
            <asp:DropDownList ID="ddlSexo" runat="server">
                <asp:ListItem Value="m">Masculino</asp:ListItem>
                <asp:ListItem Value="f">Feminino</asp:ListItem>
            </asp:DropDownList>

            <label>Categoria Genérica</label>
            <asp:DropDownList ID="ddlCategoria" runat="server">
                <asp:ListItem Value="calça">Calça</asp:ListItem>
                <asp:ListItem Value="camisa">Camisa</asp:ListItem>
                <asp:ListItem Value="terno">Terno</asp:ListItem>
                <asp:ListItem Value="sapato">Sapato</asp:ListItem>
                <asp:ListItem Value="chapeu">Chapéu</asp:ListItem>
                <asp:ListItem Value="oculos">Óculos</asp:ListItem>
                <asp:ListItem Value="gravata">Gravata</asp:ListItem>
                <asp:ListItem Value="bengala">Bengala</asp:ListItem>
            </asp:DropDownList>

            <label>Imagem do Produto</label>
            <asp:FileUpload ID="fileImagem" runat="server" />

            <asp:Button 
                ID="btnSalvar" 
                runat="server" 
                Text="Salvar Produto" 
                CssClass="btn" 
                OnClick="btnSalvar_Click" />

            <br /><br />
            <asp:Label ID="lblMsg" runat="server" ForeColor="Green"></asp:Label>

        </div>
    </form>
</body>
</html>
