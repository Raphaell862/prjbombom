<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="sobrenos.aspx.cs" Inherits="lojaRoupasOnline.sobrenos" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1.0" />
    <title>Sobre Nós</title>
    <link href="cssPrincipal.css" rel="stylesheet" />
    <link href="cssPrincipal1.css" rel="stylesheet" />
    <link href="sobrenos.css" rel="stylesheet" />
</head>
<body>
    <form id="form1" runat="server">
        <header>
            <div class="desktop-header">
                <div class="caixaContemOpcionais">
                    <div class="caixaLogotipo"></div>
                    <div class="caixaNome">
                        <h1 class="h1NomeEmpresa">KINGSTEIN</h1>
                    </div>
                    <div class="caixaContemBotao">
                        <div class="caixaContemBotao2">
                            <div class="caixaButaoCadastro" onclick="window.location.href='loginUsuario.aspx'"></div>
                            <div class="caixaButaoCarrinho" onclick="window.location.href='WebForm1.aspx'"></div>
                            <div class="caixaButaoSuporte" onclick="window.location.href='suporte.aspx'"></div>
                        </div>
                    </div>
                </div>

                <div class="caixaContemMenus">
                     <div class="caixadeopcaodemenu1"><a class="linkMenu1" href="WebForm1.aspx">Carrinho</a></div>
  <div class="caixadeopcaodemenu1"><a class="linkMenu1" href="usuario.aspx">Login</a></div>
  <div class="caixadeopcaodemenu1"><a class="linkMenu1" href="suporte.aspx">Suporte</a></div>
                </div>

            <div class="mobile-header">
                <div class="mobile-top">
                    <div class="caixaLogotipo"></div>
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

        <main class="kingstein-about">
            <div class="caixaMain2">
                <section id="sobre">
                    <h2>Sobre Nós</h2>
                    <p>
                        A KINGSTEIN é especializada em roupas sociais e ternos feitos para quem busca
                        elegância, conforto e acabamento profissional. Cada peça é desenvolvida com atenção
                        ao caimento, à qualidade dos tecidos e à durabilidade.
                    </p>
                </section>

                <section id="missao">
                    <h2>Missão</h2>
                    <p>
                        Entregar roupas sociais de alto padrão que valorizem o estilo e a presença dos nossos clientes.
                    </p>
                </section>

                <section id="visao">
                    <h2>Visão</h2>
                    <p>
                        Tornar-se referência nacional em moda social e alfaiataria moderna.
                    </p>
                </section>

                <section id="valores">
                    <h2>Valores</h2>
                    <ul>
                        <li>Elegância em cada detalhe</li>
                        <li>Compromisso com a qualidade</li>
                        <li>Atendimento profissional e personalizado</li>
                        <li>Autenticidade e responsabilidade</li>
                    </ul>
                </section>

                <section id="historia">
                    <h2>Nossa História</h2>
                    <h3>2018</h3>
                    <p>Início da KINGSTEIN, com foco em roupas sociais masculinas.</p>
                    <h3>2020</h3>
                    <p>Expansão da linha de ternos e lançamento da loja online.</p>
                    <h3>2023</h3>
                    <p>Crescimento nacional e ampliação para novos modelos e coleções.</p>
                </section>

                <section id="produtos">
                    <h2>O que oferecemos</h2>
                    <ul>
                        <li>Ternos completos</li>
                        <li>Camisas sociais</li>
                        <li>Calças de alfaiataria</li>
                        <li>Blazers e coletes</li>
                        <li>Acessórios sociais</li>
                    </ul>
                </section>

                <section id="contato">
                    <h2>Contato</h2>
                    <p>Email: atendimento@kingstein.com</p>
                    <p>Endereço: Av. Tiradentes, 615 — São Paulo, SP</p>
                    <p>Telefone: +55 (11) 9643-3053</p>
                </section>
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

        <script src="jsPgnPrincipal.js"></script>
    </form>
</body>
</html>
