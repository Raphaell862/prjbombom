''  <%@ Page Language="C#" AutoEventWireup="true" CodeBehind="paginaInicial.aspx.cs" Inherits="lojaRoupasOnline.paginaInicial" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta charset="utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <link href="cssPrincipal1.css" rel="stylesheet" />
    <title>KINGSTEIN</title>
</head>
<body>
<form id="form1" runat="server">
 <asp:HiddenField ID="hfIdProduto" runat="server" />

<!--<asp:HiddenField ID="HiddenField1" runat="server" />-->

<script src="jsPgnPrincipal.js"></script>

<header>
    <div class="desktop-header">
        <div class="caixaContemOpcionais">
            <div class="caixaLogotipo"></div>
            <div class="caixaNome">
                <h1 class="h1NomeEmpresa">KINGSTEIN</h1>
            </div>
            
            <div class="caixaPesquisaDesktop">
                <asp:TextBox ID="txtPesquisaDesktop" runat="server" CssClass="barraPesquisa" placeholder="Pesquisar..."></asp:TextBox>
                <asp:Button ID="btnPesquisaDesktop" runat="server" Text="&#128269;" CssClass="btnPesquisa" OnClick="btnPesquisaDesktop_Click" />
            </div>

            <div class="caixaContemBotao">
                <div class="caixaContemBotao2">
                    <div class="caixaButaoCadastro" onclick="window.location.href='usuario.aspx'"></div>
                    <div class="caixaButaoCarrinho" onclick="window.location.href='webForm1.aspx'"></div>
                    <div class="caixaButaoSuporte" onclick="window.location.href='suporte.aspx'"></div>
                </div>

            </div>
        </div>
        </div>
        <div class="caixaContemMenus">
            <div class="caixadeopcaodemenu1">
            
            <div class="caixadeopcaodemenu1"><a class="linkMenu1" href="WebForm1.aspx">Carrinho</a></div>
            <div class="caixadeopcaodemenu1"><a class="linkMenu1" href="usuario.aspx">Login</a></div>
            <div class="caixadeopcaodemenu1"><a class="linkMenu1" href="suporte.aspx">Suporte</a></div>
        </div>
    </div>

    <div class="mobile-header">
        <div class="mobile-top">
            <div class="caixaLogotipo"></div>
            
            <div class="caixaPesquisaMobile">
                <asp:TextBox ID="txtPesquisaMobile" runat="server" CssClass="barraPesquisa" placeholder="Pesquisar..."></asp:TextBox>
                <asp:Button ID="btnPesquisaMobile" runat="server" Text="&#128269;" CssClass="btnPesquisa" />
            </div>

            <div class="caixaNomeMobile"><h1 class="h1NomeMobile"></h1></div>
            
            <div class="mobile-hamburger" onclick="toggleMobileMenu()">&#9776;</div>
        </div>
        <div class="mobile-menu" id="mobileMenu">
            <a href="novidade.aspx">Novidades</a>
            <a href="suporte.aspx">Suporte</a>

           

            <div class="mobile-submenu">
                <a href="#">Feminino &#9656;</a>
                <div class="mobile-subopcao">
                    <a href="paginaFemininoCamisa.aspx">Camisa</a>
                    <a href="paginaFemininoCalca.aspx">Calça</a>
                    <a href="paginaFemininoAcessorio.aspx">Acessório</a>
                </div>
            </div>

            <div class="mobile-submenu">
                <a href="#">Infantil &#9656;</a>
                <div class="mobile-subopcao">
                    <a href="paginaInfantilMenino.aspx">Menino</a>
                    <a href="paginaInfantilMenina.aspx">Menina</a>
                </div>
            </div>
        </div>
    </div>

</header>

<<main>
    <div class="caixaMain2">
            <!-- PAINEL CONFIRMAR -->
    <asp:Panel ID="pnlConfirmar" runat="server" Visible="false">
        <asp:Label ID="lblPergunta" runat="server" Text="Adicionar ao carrinho?"></asp:Label>
        <asp:Button ID="btnSim" runat="server" Text="Sim" OnClick="btnSim_Click" />
        <asp:Button ID="btnNao" runat="server" Text="Não" OnClick="btnNao_Click" />
    </asp:Panel>
        <div class="caixaCamisas">

            <!-- PRODUTO 1 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image1" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno1.jpg"
                        CommandArgument="1"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome1" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco1" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 2 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image2" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno2.jpg"
                        CommandArgument="2"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome2" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco2" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 3 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image3" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno3.jpg"
                        CommandArgument="3"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome3" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco3" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 4 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image4" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno4.jpg"
                        CommandArgument="4"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome4" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco4" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 5 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image5" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno5.jpg"
                        CommandArgument="5"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome5" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco5" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 6 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image6" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno6.jpg"
                        CommandArgument="6"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome6" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco6" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 7 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image7" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno7.jpg"
                        CommandArgument="7"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome7" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco7" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 8 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image8" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno8.jpg"
                        CommandArgument="8"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome8" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco8" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 9 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image9" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno9.jpg"
                        CommandArgument="9"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome9" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco9" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 10 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image10" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno10.jpg"
                        CommandArgument="10"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome10" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco10" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 11 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image11" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno11.jpg"
                        CommandArgument="11"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome11" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco11" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 12 -->
            <div class="caixaProduto">
                <div class="caixaProduto1">
                    <asp:ImageButton ID="Image12" runat="server" CssClass="imgProduto"
                        ImageUrl="~/imagens/terno12.jpg"
                        CommandArgument="12"
                        OnClick="SelecionarProduto" />
                </div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome12" runat="server" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco12" runat="server" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>

            <!-- PRODUTO 13 -->
           
    </div>
</main>




        


<footer>
    <div class="caixaFooterPrincipal">
        <div class="caixaFooter">
            <p class="pTxtFooter">Mais:</p>
            <a class="aLinkFooter" href="sobrenos.aspx">Sobre nós</a>
        </div>
        <div class="caixaFooter"></div>
        <div class="caixaFooter"></div>
        <div class="caixaFooter"></div>
    </div>
</footer>


</form>
</body>
</html>  