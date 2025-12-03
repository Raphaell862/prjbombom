<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="suporte.aspx.cs" Inherits="lojaRoupasOnline.suporte" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
<meta http-equiv="Content-Type" content="text/html; charset=utf-8"/>
    
    <link href="cssPrincipal.css" rel="stylesheet" />
    <link href="pgnChat.css" rel="stylesheet" />
    <title></title>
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
            </div>

            <div class="caixaContemBotao">
                <div class="caixaContemBotao2">
                    <div class="caixaButaoCadastro" onclick="window.location.href='usuario.aspx'"></div>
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

<main>
   <div class="caixaMensagem"><div class="caixaMensagem1" id="MensagensDiv" runat="server"></div>
     <br /><div class="caixaMensagem2">
    <asp:TextBox ID="txtMensagem" runat="server" Width="250px"></asp:TextBox>
<asp:FileUpload ID="fileImagem" runat="server" /></div>
    <asp:Button ID="btnAbrirReclamacao" runat="server" Text="Abrir a Reclamação" style="height: 26px" OnClick="BtnAbrirReclamacao_Click"/>
    
    <asp:Button ID="btnEnviar" runat="server" Text="Enviar" OnClick="btnEnviar_Click"  style="height: 26px; display: none" />
    <asp:Button ID="btncancelarReclamação" runat="server" Text="Cancelar uma Reclamação" style="height: 26px; display: none" OnClick="btncancelarReclamação_Click" />
    
            <asp:Button ID="Voltar" runat="server" Text="Voltar" OnClick="Voltar_Click" />
      </div>

   
    </main>
<footer>
    <div class="caixaFooterPrincipal" style="display: block;">
        <div class="caixaFooter" style="display:flex; align-items:center; gap:10px;">
        </div>
        <div class="caixaFooter">
            <p class="pTxtFooter">Mais:</p>
            <a class="aLinkFooter" href="sobrenos.aspx">Sobre nós</a>
        </div>
        <div class="caixaFooter"></div>
        <div class="caixaFooter"></div>
    </div>
</footer>
</form>
</body>
</html>  