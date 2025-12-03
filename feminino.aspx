<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="feminino.aspx.cs" Inherits="lojaRoupasOnline.feminino" %>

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
                <asp:Button ID="btnPesquisaDesktop" runat="server" Text="&#128269;" CssClass="btnPesquisa" Onclick="btnPesquisaDesktop_Click1" />
            </div>

            <div class="caixaContemBotao">
                <div class="caixaContemBotao2">
                    <div class="caixaButaoCadastro" onclick="window.location.href='loginUsuario.aspx'"></div>
                    <div class="caixaButaoCarrinho" onclick="window.location.href='carrrinho.aspx'"></div>
                    <div class="caixaButaoSuporte" onclick="window.location.href='suporte.aspx'"></div>
                </div>
            </div>
        </div>

        <div class="caixaContemMenus">
            <div class="caixadeopcaodemenu1">
                <a class="linkMenu11" href="masculino.aspx">Masculino</a>
               <!-- <div class="caixaMenuLinks">
                    <div class="submenu">
                        <a href="#">Masculino</a>
                        <div class="subopcao">
                            <a href="paginaMasculinoCamisa.aspx" class="butaoMenu">Camisa</a>
                            <a href="paginaMasculinoCalca.aspx" class="butaoMenu">Calça</a>
                            <a href="paginaMasculinoAcessorio.aspx" class="butaoMenu">Acessório</a>
                        </div>
                    </div>
                    <div class="submenu">
                        <a href="#">Feminino</a>
                        <div class="subopcao">
                            <a href="paginaFemininoCamisa.aspx" class="butaoMenu">Camisa</a>
                            <a href="paginaFemininoCalca.aspx" class="butaoMenu">Calça</a>
                            <a href="paginaFemininoAcessorio.aspx" class="butaoMenu">Acessório</a>
                        </div>
                    </div>
                    <div class="submenu">
                        <a href="#">Infantil</a>
                        <div class="subopcao">
                            <a href="paginaInfantilMenino.aspx">Menino</a>
                            <a href="paginaInfantilMenina.aspx">Menina</a>
                        </div>
                    </div>
                </div>
            </div>-->
            <div class="caixadeopcaodemenu1"><a class="linkMenu1" href="feminino.aspx">Feminino</a></div>
            <div class="caixadeopcaodemenu1"><a class="linkMenu1" href="oferta.aspx">Ofertas</a></div>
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
            <a href="oferta.aspx">Ofertas</a>
            <a href="suporte.aspx">Suporte</a>

            <div class="mobile-submenu">
                <a href="#">Masculino &#9656;</a>
                <div class="mobile-subopcao">
                    <a href="paginaMasculinoCamisa.aspx">Camisa</a>
                    <a href="paginaMasculinoCalca.aspx">Calça</a>
                    <a href="paginaMasculinoAcessorio.aspx">Acessório</a>
                </div>
            </div>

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

<main>
    
    <div class="caixaMain2">
        <p>Roupas femininas</p>
        <div class="caixaCamisas">
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image1" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome1" runat="server" Text="Nome Produto 1" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco1" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image2" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome2" runat="server" Text="Nome Produto 2" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco2" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image3" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome3" runat="server" Text="Nome Produto 3" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco3" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image4" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome4" runat="server" Text="Nome Produto 4" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco4" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
        </div>

        <div class="caixaCalsas">
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Imag5" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome5" runat="server" Text="Nome Produto 6" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco5" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image6" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome6" runat="server" Text="Nome Produto 6" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco6" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image7" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome7" runat="server" Text="Nome Produto 7" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco7" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image8" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome8" runat="server" Text="Nome Produto 8" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco8" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
        </div>

        <div class="caixaAcessorios">
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image9" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome9" runat="server" Text="Produto 9" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco9" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image10" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome10" runat="server" Text="Produto 10" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco10" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image11" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome11" runat="server" Text="Produto 11" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco11" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image12" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome12" runat="server" Text="Produto 12" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco12" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
        </div>

        <div class="caixaInfantil">
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image13" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome13" runat="server" Text="Produto 13" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco13" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image14" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome14" runat="server" Text="Produto 17[4" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco14" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image15" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome15" runat="server" Text="Produto 15" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco15" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
            <div class="caixaProduto">
                <div class="caixaProduto1"><asp:Image ID="Image16" runat="server" CssClass="imgProduto" /></div>
                <div class="caixaProduto2">
                    <asp:Label ID="lblNome16" runat="server" Text="Produto 16" CssClass="lblNomeProduto"></asp:Label>
                    <asp:Label ID="lblPreco16" runat="server" Text="R$ 00,00" CssClass="lblPrecoProduto"></asp:Label>
                </div>
            </div>
        </div>
        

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