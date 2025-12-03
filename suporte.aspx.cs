using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lojaRoupasOnline
{

    public partial class suporte : System.Web.UI.Page
    {
        private Conexao conexao;
        protected void Page_Load(object sender, EventArgs e)
        { //Verifica se o Usuario logou;
            if (Session["logado"] == null || Session["logado"].ToString() != "1")
            {
                Response.Redirect("loginUsuario.aspx");
            }
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);
            String session = Session["id_cliente"].ToString();
            string sqlCOMMAND = @"
    SELECT dataEnvio, imagem, id_Funcionario, texto 
    FROM mensagem 
    WHERE id_cliente = @idCliente
    ORDER BY dataEnvio;

    SELECT id_cliente 
    FROM Reclamacoes 
    WHERE id_cliente = @idCliente;
";

            SqlCommand command = new SqlCommand(sqlCOMMAND, conexao.AbriConexao());
            command.Parameters.AddWithValue("@idCliente", session);
            command.Connection = conexao.AbriConexao();
            command.CommandText = sqlCOMMAND;
            SqlDataReader dr = command.ExecuteReader();
                while (dr.Read())
                {
                    // CLIENTE MANDOU IMAGEM
                    if (dr["imagem"] != DBNull.Value && dr["id_Funcionario"] == DBNull.Value)
                    {
                        Label lblHora = new Label();
                        Label lblMsg = new Label();

                        lblHora.Text = dr["dataEnvio"].ToString();
                        lblMsg.Text = dr["texto"].ToString();
                        lblHora.ForeColor = System.Drawing.Color.Red;
                        lblMsg.ForeColor = System.Drawing.Color.Green;

                        lblHora.CssClass = "msgCliente";
                        lblMsg.CssClass = "msgCliente";

                        byte[] bytesImage = (byte[])dr["imagem"];
                        string base64String = Convert.ToBase64String(bytesImage, 0, bytesImage.Length);

                        Image img = new Image();
                        img.ImageUrl = "data:image/png;base64," + base64String;
                        img.Width = new Unit(100, UnitType.Pixel);
                        img.Height = new Unit(100, UnitType.Pixel);
                        img.CssClass = "msgCliente";

                        // CLIENTE - ESQUERDA
                        lblHora.Style["margin-right"] = "5px";
                        img.Style["margin-right"] = "5px";
                        lblMsg.Style["margin-right"] = "5px";

                        lblHora.Style["display"] = "block";
                        img.Style["display"] = "block";
                        lblMsg.Style["display"] = "block";

                    lblHora.Style["margin-left"] = "80%";
                    img.Style["margin-left"] = "80%";
                    lblMsg.Style["margin-left"] = "80%";

                    MensagensDiv.Controls.Add(lblHora);
                        MensagensDiv.Controls.Add(img);
                        MensagensDiv.Controls.Add(lblMsg);
                    }

                    // CLIENTE MANDOU TEXTO
                    else if (dr["id_funcionario"] == DBNull.Value)
                    {
                        Label lblMsg = new Label();
                        Label lblHora = new Label();

                        lblHora.Text = dr["dataEnvio"].ToString();
                        lblMsg.Text = dr["texto"].ToString();
                        lblHora.ForeColor = System.Drawing.Color.Red;
                        lblMsg.ForeColor = System.Drawing.Color.Green;

                        lblMsg.CssClass = "msgCliente";
                        lblHora.CssClass = "msgCliente";

                        // CLENTE  ESQUERDA
                        lblHora.Style["margin-left"] = "5px";
                        lblMsg.Style["margin-left"] = "5px";

                        lblHora.Style["display"] = "block";
                        lblMsg.Style["display"] = "block";

                    lblHora.Style["margin-left"] = "80%";
                    lblMsg.Style["margin-left"] = "80%";

                    MensagensDiv.Controls.Add(lblHora);
                        MensagensDiv.Controls.Add(lblMsg);
                    }

                    // FUNCIONÁRIO MANDOU IMAGEM
                    else if (dr["id_funcionario"] != DBNull.Value && dr["imagem"] != DBNull.Value)
                    {
                        Label lblHora = new Label();
                        Label lblMsg = new Label();

                        lblHora.Text = dr["dataEnvio"].ToString();
                        lblMsg.Text = dr["texto"].ToString();
                        lblHora.ForeColor = System.Drawing.Color.Red;
                        lblMsg.ForeColor = System.Drawing.Color.Blue;

                        lblHora.CssClass = "msgFuncionario";
                        lblMsg.CssClass = "msgFuncionario";

                        byte[] bytesImage = (byte[])dr["imagem"];
                        string base64String = Convert.ToBase64String(bytesImage, 0, bytesImage.Length);

                        Image img = new Image();
                        img.ImageUrl = "data:image/png;base64," + base64String;
                        img.Width = new Unit(100, UnitType.Pixel);
                        img.Height = new Unit(100, UnitType.Pixel);
                        img.CssClass = "msgFuncionario";

                        // FUNCIONÁRIO DIREITA
                        lblHora.Style["margin-left"] = "80%";
                        img.Style["margin-left"] = "80%";
                        lblMsg.Style["margin-left"] = "80%";

                        lblHora.Style["display"] = "block";
                        img.Style["display"] = "block";
                        lblMsg.Style["display"] = "block";

                        MensagensDiv.Controls.Add(lblHora);
                        MensagensDiv.Controls.Add(img);
                        MensagensDiv.Controls.Add(lblMsg);
                    }

                    // FUNCIONARIO MANDOU TEXTO
                    else if (dr["id_funcionario"] != DBNull.Value)
                    {
                        Label lblHora = new Label();
                        Label lblMsg = new Label();

                        lblHora.Text = dr["dataEnvio"].ToString();
                        lblMsg.Text = dr["texto"].ToString();
                        lblHora.ForeColor = System.Drawing.Color.Red;
                        lblMsg.ForeColor = System.Drawing.Color.Blue;

                        lblHora.CssClass = "msgFuncionario";
                        lblMsg.CssClass = "msgFuncionario";

                        // FUNCIONÁRIO → DIREITA
                        lblHora.Style["margin-right"] = "80%";
                        lblMsg.Style["margin-right"] = "80%";

                        lblHora.Style["display"] = "block";
                        lblMsg.Style["display"] = "block";

                        MensagensDiv.Controls.Add(lblHora);
                        MensagensDiv.Controls.Add(lblMsg);
                    }
                }
                dr.NextResult();
                if (dr.Read())
                {
                        // Já existe uma reclamação aberta
                        btnEnviar.Style["display"] = "block";
                        btncancelarReclamação.Style["display"] = "block";
                        btnAbrirReclamacao.Style["display"] = "none";
                    }
                    else
                    {
                        // Não existe reclamação aberta
                        btnEnviar.Style["display"] = "none";
                        btncancelarReclamação.Style["display"] = "none";
                        btnAbrirReclamacao.Style["display"] = "block";
                    }



            dr.Close();

            conexao.FecharConexao();
        }

        

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                string session = Session["id_cliente"].ToString();
                SqlCommand command = new SqlCommand();
                command.Connection = conexao.AbriConexao();

                DateTime agora = DateTime.Now;

                // Se NÃO tem imagem
                if (!fileImagem.HasFile)
                {
                    command.CommandText = "INSERT INTO mensagem (id_cliente, texto, dataEnvio) VALUES (@id, @texto, @data)";
                    command.Parameters.AddWithValue("@id", session);
                    command.Parameters.AddWithValue("@texto", txtMensagem.Text);
                    command.Parameters.AddWithValue("@data", agora);
                    command.ExecuteNonQuery();

                    // Exibe mensagem no chat
                    Label lblHora = new Label();
                    Label lblTexto = new Label();

                    lblHora.Text = agora.ToString("HH:mm"); // horário antes do texto
                    lblHora.ForeColor = System.Drawing.Color.Red;
                    lblHora.CssClass = "msgCliente";
                    lblHora.Style["margin-left"] = "80%";
                    lblHora.Style["display"] = "block";

                    lblTexto.Text = txtMensagem.Text;
                    lblTexto.ForeColor = System.Drawing.Color.Green;
                    lblTexto.CssClass = "msgCliente";
                    lblTexto.Style["display"] = "block";

                    MensagensDiv.Controls.Add(lblHora);
                    MensagensDiv.Controls.Add(lblTexto);
                }

                // Se TEM imagem
                if (fileImagem.HasFile)
                {
                    byte[] bytesImage = fileImagem.FileBytes;

                    command.CommandText = "INSERT INTO mensagem (id_cliente, texto, imagem, dataEnvio) VALUES (@id, @texto, @img, @data)";
                    command.Parameters.AddWithValue("@id", session);
                    command.Parameters.AddWithValue("@texto", txtMensagem.Text);
                    command.Parameters.Add("@img", SqlDbType.VarBinary).Value = bytesImage;
                    command.Parameters.AddWithValue("@data", agora);
                    command.ExecuteNonQuery();

                    string base64String = Convert.ToBase64String(bytesImage);

                    // Exibe mensagem no chat
                    Label lblHora = new Label();
                    Label lblTexto = new Label();
                    Image img = new Image();

                    // Exibe a Hora no Chat
                    lblHora.Text = agora.ToString("HH:mm");
                    lblHora.ForeColor = System.Drawing.Color.Red;
                    lblHora.CssClass = "msgCliente";
                    lblHora.Style["margin-left"] = "80%";
                    lblHora.Style["display"] = "block";

                    lblTexto.Text = txtMensagem.Text;
                    lblTexto.ForeColor = System.Drawing.Color.Green;
                    lblTexto.CssClass = "msgCliente";
                    lblTexto.Style["display"] = "block";

                    // Exibe a imagem
                    img.ImageUrl = "data:image/png;base64," + base64String;
                    img.Width = 100;
                    img.Height = 100;
                    img.CssClass = "msgCliente";
                    img.Style["margin-left"] = "80%";
                    img.Style["display"] = "block";

                    MensagensDiv.Controls.Add(lblHora);
                    MensagensDiv.Controls.Add(lblTexto);
                    MensagensDiv.Controls.Add(img);
                }
            }

            conexao.FecharConexao();
            Response.Redirect("suporte.aspx");



        }

        protected void BtnAbrirReclamacao_Click(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                SqlConnection conn = conexao.AbriConexao(); // Abri a conexão e obter o objeto SqlConnection

                try
                {
                    // 1. Obtém o ID do cliente da Sessão
                    string idClienteString = Session["id_cliente"].ToString();

                    SqlCommand command = new SqlCommand();
                    command.Connection = conn;

                    // 2. Corrigido: Usando Parâmetros para Segurança 🔒
                    command.CommandText = "INSERT INTO reclamacoes (id_cliente) VALUES (@idCliente)";
                    command.Parameters.AddWithValue("@idCliente", Convert.ToInt32(idClienteString)); // Converte para INT

                    command.ExecuteNonQuery();

                    btnEnviar.Style["display"] = "block";
                    btncancelarReclamação.Style["display"] = "block";
                    btnAbrirReclamacao.Style["display"] = "none";
                }
                catch (Exception ex)
                {

                }
                finally
                {
                    // 4. Garante que a conexão seja fechada
                    conexao.FecharConexao();
                }
            }
        }
        protected void btncancelarReclamação_Click(object sender, EventArgs e)
        {
            if (IsPostBack)
            {
                string session = Session["id_cliente"].ToString();

                string sqlCmd = @"DELETE FROM reclamacoes WHERE id_cliente = @session;
               DELETE FROM mensagem WHERE id_cliente = @session;";
                SqlCommand command = new SqlCommand(sqlCmd, conexao.AbriConexao());
                command.Parameters.AddWithValue("@session", session);
                command.ExecuteNonQuery();
                btnEnviar.Style["display"] = "none";
                btncancelarReclamação.Style["display"] = "none";
                btnAbrirReclamacao.Style["display"] = "block";

                conexao.FecharConexao();

                Response.Redirect("suporte.aspx");
            }

        }

        protected void Voltar_Click(object sender, EventArgs e)
        {
            Response.Redirect("pgnInicial.aspx");
        }
    }
}