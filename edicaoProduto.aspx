<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="edicaoProduto.aspx.cs" Inherits="lojaRoupasOnline.edicaoProduto" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Editar Produtos</title>
    <style>
        body {
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background-color: #f9f9f9;
            margin: 0;
            padding: 20px;
        }

        h2 {
            color: #333;
            margin-bottom: 20px;
        }

        /* GridView */
        .gv-container {
            overflow-x: auto;
            margin-bottom: 30px;
        }

        table {
            border-collapse: collapse;
            width: 100%;
            background-color: #fff;
            border-radius: 8px;
            box-shadow: 0 2px 5px rgba(0,0,0,0.1);
        }

        th, td {
            padding: 12px 15px;
            border-bottom: 1px solid #ddd;
            text-align: left;
        }

        th {
            background-color: #4CAF50;
            color: white;
            text-transform: uppercase;
            letter-spacing: 0.05em;
        }

        tr:nth-child(even) {
            background-color: #f2f2f2;
        }

        tr:hover {
            background-color: #e0f7fa;
            cursor: pointer;
        }

        /* Painel de edição */
        #pnlEditar {
            background-color: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 2px 8px rgba(0,0,0,0.15);
            max-width: 600px;
            margin-top: 20px;
        }

        label {
            display: block;
            margin-top: 10px;
            font-weight: bold;
            color: #333;
        }

        input[type=text],
        input[type=number],
        select,
        input[type=file] {
            width: 100%;
            padding: 10px;
            margin-top: 4px;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
            font-size: 14px;
        }

        input:focus,
        select:focus {
            border-color: #4CAF50;
            outline: none;
            box-shadow: 0 0 5px rgba(76, 175, 80, 0.5);
        }

        /* Botões */
        button, .aspNetButton, input[type=submit] {
            background-color: #4CAF50;
            color: white;
            padding: 10px 18px;
            margin-top: 15px;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            font-size: 15px;
            transition: background-color 0.3s ease;
        }

        button:hover, .aspNetButton:hover, input[type=submit]:hover {
            background-color: #45a049;
        }

        .success {
            color: #2e7d32;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .error {
            color: #c62828;
            font-weight: bold;
            margin-bottom: 15px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <h2>Editar Produtos</h2>

        <asp:Label ID="lblMensagem" runat="server" Text="" />

        <asp:GridView ID="gvProdutos" runat="server" AutoGenerateColumns="False" 
            OnSelectedIndexChanged="gvProdutos_SelectedIndexChanged" DataKeyNames="ID_prod">
            <Columns>
                <asp:BoundField DataField="ID_prod" HeaderText="ID" ReadOnly="True" />
                <asp:BoundField DataField="nome_modelo_prod" HeaderText="Nome" />
                <asp:BoundField DataField="Descricao_modelo_prod" HeaderText="Descrição" />
                <asp:BoundField DataField="Estoque_modelo_produto" HeaderText="Estoque" />
                <asp:BoundField DataField="preco_modelo_produto" HeaderText="Preço" DataFormatString="{0:C}" />
                <asp:BoundField DataField="categoria_meninoOuMenina" HeaderText="M/F" />
                <asp:BoundField DataField="categoria_generica" HeaderText="Categoria" />
                <asp:ButtonField Text="Editar" CommandName="Select" />
            </Columns>
        </asp:GridView>

        <asp:Panel ID="pnlEditar" runat="server" Visible="false">
            <h3>Editar Produto</h3>
            <asp:HiddenField ID="hfIDProduto" runat="server" />

            <label>Nome:</label>
            <asp:TextBox ID="txtNome" runat="server"></asp:TextBox>

            <label>Descrição:</label>
            <asp:TextBox ID="txtDescricao" runat="server"></asp:TextBox>

            <label>Estoque:</label>
            <asp:TextBox ID="txtEstoque" runat="server" TextMode="Number"></asp:TextBox>

            <label>Preço:</label>
            <asp:TextBox ID="txtPreco" runat="server" TextMode="Number" Step="0.01"></asp:TextBox>

            <label>M/F:</label>
            <asp:DropDownList ID="ddlMF" runat="server">
                <asp:ListItem Value="m">Masculino</asp:ListItem>
                <asp:ListItem Value="f">Feminino</asp:ListItem>
            </asp:DropDownList>

            <label>Categoria:</label>
            <asp:DropDownList ID="ddlCategoria" runat="server">
                <asp:ListItem Value="calça">Calça</asp:ListItem>
                <asp:ListItem Value="camisa">Camisa</asp:ListItem>
                <asp:ListItem Value="terno">Terno</asp:ListItem>
                <asp:ListItem Value="sapato">Sapato</asp:ListItem>
                <asp:ListItem Value="chapeu">Chapéu</asp:ListItem>
                <asp:ListItem Value="óculos">Óculos</asp:ListItem>
                <asp:ListItem Value="gravata">Gravata</asp:ListItem>
                <asp:ListItem Value="bengala">Bengala</asp:ListItem>
            </asp:DropDownList>

            <label>Imagem:</label>
            <asp:FileUpload ID="fuImagem" runat="server" />

            <asp:Button ID="btnSalvar" runat="server" Text="Salvar Alterações" OnClick="btnSalvar_Click" />
        </asp:Panel>
    </form>
</body>
</html>
