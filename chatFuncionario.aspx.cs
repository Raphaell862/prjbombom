using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lojaRoupasOnline
{
    public partial class chatFuncionario : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["logadoFuncionario"] == null || Session["logadoFuncionario"].ToString() != "3")
            {
                Response.Redirect("loginFuncionario.aspx");
            }

            if (!IsPostBack)
            {
                if (Session["id_cliente"] == null)
                    return;

                conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);
                SqlCommand command = new SqlCommand();
                SqlDataReader dr = null;

                try
                {
                    command.Connection = conexao.AbriConexao();
                    command.CommandText =
                        "SELECT dataEnvio, imagem, id_funcionario, texto FROM mensagem WHERE id_cliente = @cli ORDER BY dataEnvio";
                    command.Parameters.AddWithValue("@cli", Session["id_cliente"]);

                    dr = command.ExecuteReader();

                    while (dr.Read())
                    {
                        bool temImagem = dr["imagem"] != DBNull.Value;
                        bool clienteEnviou = dr["id_funcionario"] == DBNull.Value;

                        string hora = dr["dataEnvio"].ToString();
                        string texto = dr["texto"].ToString();

                        if (clienteEnviou)
                        {
                            Label lblHora = new Label();
                            lblHora.Text = hora;
                            lblHora.CssClass = "msgCliente";
                            lblHora.ForeColor = System.Drawing.Color.Red;
                            lblHora.Style["display"] = "block";
                            lblHora.Style["margin-left"] = "5px";
                            MensagensDiv.Controls.Add(lblHora);

                            if (temImagem)
                            {
                                string base64 = Convert.ToBase64String((byte[])dr["imagem"]);
                                Image img = new Image();
                                img.ImageUrl = "data:image/png;base64," + base64;
                                img.Width = new Unit(100, UnitType.Pixel);
                                img.Height = new Unit(100, UnitType.Pixel);
                                img.CssClass = "msgCliente";
                                img.Style["display"] = "block";
                                img.Style["margin-left"] = "5px";
                                MensagensDiv.Controls.Add(img);
                            }

                            Label lblTexto = new Label();
                            lblTexto.Text = texto;
                            lblTexto.CssClass = "msgCliente";
                            lblTexto.ForeColor = System.Drawing.Color.Green;
                            lblTexto.Style["display"] = "block";
                            lblTexto.Style["margin-left"] = "5px";
                            MensagensDiv.Controls.Add(lblTexto);
                        }
                        else
                        {
                            Label lblHora = new Label();
                            lblHora.Text = hora;
                            lblHora.CssClass = "msgFuncionario";
                            lblHora.ForeColor = System.Drawing.Color.Red;
                            lblHora.Style["display"] = "block";
                            lblHora.Style["margin-right"] = "5px";
                            lblHora.Style["text-align"] = "right";
                            MensagensDiv.Controls.Add(lblHora);

                            if (temImagem)
                            {
                                string base64 = Convert.ToBase64String((byte[])dr["imagem"]);
                                Image img = new Image();
                                img.ImageUrl = "data:image/png;base64," + base64;
                                img.Width = new Unit(100, UnitType.Pixel);
                                img.Height = new Unit(100, UnitType.Pixel);
                                img.CssClass = "msgFuncionario";
                                img.Style["display"] = "block";
                                img.Style["margin-right"] = "5px";
                                MensagensDiv.Controls.Add(img);
                            }

                            Label lblTexto = new Label();
                            lblTexto.Text = texto;
                            lblTexto.CssClass = "msgFuncionario";
                            lblTexto.ForeColor = System.Drawing.Color.Blue;
                            lblTexto.Style["display"] = "block";
                            lblTexto.Style["margin-right"] = "5px";
                            lblTexto.Style["text-align"] = "right";
                            MensagensDiv.Controls.Add(lblTexto);
                        }
                    }
                }
                finally
                {
                    if (dr != null && !dr.IsClosed)
                        dr.Close();

                    command.Dispose();

                    if (conexao != null)
                        conexao.FecharConexao();
                }
            }
        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            if (Session["id_cliente"] == null || Session["id_funcionario"] == null)
                return;

            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);
            SqlCommand command = new SqlCommand();

            try
            {
                command.Connection = conexao.AbriConexao();
                DateTime agora = DateTime.Now;

                if (!fileImagem.HasFile)
                {
                    command.CommandText =
                        "INSERT INTO mensagem (id_cliente, id_funcionario, texto, dataEnvio) VALUES (@cli, @func, @txt, @data)";

                    command.Parameters.AddWithValue("@cli", Session["id_cliente"]);
                    command.Parameters.AddWithValue("@func", Session["id_funcionario"]);
                    command.Parameters.AddWithValue("@txt", txtMensagem.Text);
                    command.Parameters.AddWithValue("@data", agora);

                    command.ExecuteNonQuery();

                    Label lblHora = new Label();
                    lblHora.Text = agora.ToString();
                    lblHora.CssClass = "msgFuncionario";
                    lblHora.ForeColor = System.Drawing.Color.Red;
                    lblHora.Style["display"] = "block";
                    lblHora.Style["margin-right"] = "5px";
                    lblHora.Style["text-align"] = "right";
                    MensagensDiv.Controls.Add(lblHora);

                    Label lblTexto = new Label();
                    lblTexto.Text = txtMensagem.Text;
                    lblTexto.CssClass = "msgFuncionario";
                    lblTexto.ForeColor = System.Drawing.Color.Blue;
                    lblTexto.Style["display"] = "block";
                    lblTexto.Style["margin-right"] = "5px";
                    lblTexto.Style["text-align"] = "right";
                    MensagensDiv.Controls.Add(lblTexto);
                }
                else
                {
                    byte[] bytesImage = fileImagem.FileBytes;

                    command.CommandText =
                        "INSERT INTO mensagem (id_cliente, id_funcionario, texto, imagem, dataEnvio) VALUES (@cli, @func, @txt, @img, @data)";

                    command.Parameters.AddWithValue("@cli", Session["id_cliente"]);
                    command.Parameters.AddWithValue("@func", Session["id_funcionario"]);
                    command.Parameters.AddWithValue("@txt", txtMensagem.Text);
                    command.Parameters.Add("@img", SqlDbType.VarBinary).Value = bytesImage;
                    command.Parameters.AddWithValue("@data", agora);


                    command.ExecuteNonQuery();

                    Label lblHora = new Label();
                    lblHora.Text = agora.ToString();
                    lblHora.CssClass = "msgFuncionario";
                    lblHora.ForeColor = System.Drawing.Color.Red;
                    lblHora.Style["display"] = "block";
                    lblHora.Style["margin-right"] = "5px";
                    lblHora.Style["text-align"] = "right";
                    MensagensDiv.Controls.Add(lblHora);

                    string base64 = Convert.ToBase64String(bytesImage);
                    Image img = new Image();
                    img.ImageUrl = "data:image/png;base64," + base64;
                    img.Width = new Unit(100, UnitType.Pixel);
                    img.Height = new Unit(100, UnitType.Pixel);
                    img.CssClass = "msgFuncionario";
                    img.Style["display"] = "block";
                    img.Style["margin-right"] = "5px";
                    MensagensDiv.Controls.Add(img);

                    Label lblTexto = new Label();
                    lblTexto.Text = txtMensagem.Text;
                    lblTexto.CssClass = "msgFuncionario";
                    lblTexto.ForeColor = System.Drawing.Color.Blue;
                    lblTexto.Style["display"] = "block";
                    lblTexto.Style["margin-right"] = "5px";
                    lblTexto.Style["text-align"] = "right";
                    MensagensDiv.Controls.Add(lblTexto);
                }
            }
            finally
            {
                command.Dispose();
                if (conexao != null)
                    conexao.FecharConexao();
            }
            Response.Redirect("chatFuncionario.aspx");
        }

        protected void btnVoltar_Click(object sender, EventArgs e)
        {
            Response.Redirect("suporteChatFuncionario.aspx");
        }

        protected void btnEncerrar_Click(object sender, EventArgs e)
        {
            if (Session["id_cliente"] == null)
            {
                Response.Redirect("suporteChatFuncionario.aspx");

                return;
            }

            string session = Session["id_cliente"].ToString();
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);
            SqlCommand command = new SqlCommand();

            try
            {
                string sqlCmd = @"DELETE FROM reclamacoes WHERE id_cliente = @session;
                                DELETE FROM mensagem WHERE id_cliente = @session;";
                command.Connection = conexao.AbriConexao();
                command.Parameters.AddWithValue("@session", session);
                command.CommandText = sqlCmd;
                command.ExecuteNonQuery();
            }
            finally
            {
                command.Dispose();
                if (conexao != null)
                    conexao.FecharConexao();
            }

            Response.Redirect("suporteChatFuncionario.aspx");
        }
    }
}