using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lojaRoupasOnline
{
    public partial class paginaInicial : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            if(Session["logado"] == null || Session["logado"].ToString() != "1") {
                Response.Redirect("loginUsuario.aspx");
                    }
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);

            if (!IsPostBack)
            {
                CarregarProdutos(null);
            }
        }

        protected void btnPesquisaDesktop_Click(object sender, EventArgs e)
        {
            CarregarProdutos(txtPesquisaDesktop.Text.Trim());
        }

        protected void btnPesquisaMobile_Click(object sender, EventArgs e)
        {
            CarregarProdutos(txtPesquisaMobile.Text.Trim());
        }

        private void CarregarProdutos(string termo)
        {
            try
            {
                SqlCommand cmd = new SqlCommand();
                cmd.Connection = conexao.AbriConexao();

                if (string.IsNullOrEmpty(termo))
                {
                    cmd.CommandText = "SELECT TOP 12 ID_prod, nome_modelo_prod, preco_modelo_produto, imagem_bin FROM produto ORDER BY ID_prod DESC";
                }
                else
                {
                    cmd.CommandText = "SELECT TOP 12 ID_prod, nome_modelo_prod, preco_modelo_produto, imagem_bin " +
                                      "FROM produto WHERE nome_modelo_prod LIKE @pesquisa ORDER BY ID_prod DESC";
                    cmd.Parameters.AddWithValue("@pesquisa", "%" + termo + "%");
                }

                SqlDataReader dr = cmd.ExecuteReader();
                ImageButton[] images = {
                    Image1, Image2, Image3, Image4, Image5, Image6,
                    Image7, Image8, Image9, Image10, Image11, Image12
                };

                Label[] nomes = {
                    lblNome1, lblNome2, lblNome3, lblNome4, lblNome5, lblNome6,
                    lblNome7, lblNome8, lblNome9, lblNome10, lblNome11, lblNome12
                };

                Label[] precos = {
                    lblPreco1, lblPreco2, lblPreco3, lblPreco4, lblPreco5, lblPreco6,
                    lblPreco7, lblPreco8, lblPreco9, lblPreco10, lblPreco11, lblPreco12
                };

                LimparSlots(images, nomes, precos);

                int index = 0;

                while (dr.Read() && index < 12)
                {
                    int id = Convert.ToInt32(dr["ID_prod"]);
                    string nome = dr["nome_modelo_prod"].ToString();
                    decimal preco = Convert.ToDecimal(dr["preco_modelo_produto"]);
                    byte[] imgBytes = dr["imagem_bin"] as byte[];

                    images[index].Visible = true;
                    nomes[index].Visible = true;
                    precos[index].Visible = true;

                    if (imgBytes != null)
                    {
                        string base64 = Convert.ToBase64String(imgBytes);
                        images[index].ImageUrl = "data:image/png;base64," + base64;
                    }
                    else
                    {
                        images[index].ImageUrl = "~/imagens/semfoto.png"; 
                    }

                    nomes[index].Text = nome;
                    precos[index].Text = "R$ " + preco.ToString("N2");

                    images[index].CommandArgument = id.ToString();

                    index++;
                }

                dr.Close();
            }
            catch (Exception ex)
            {
                Response.Write("Erro: " + ex.Message);
            }
            finally
            {
                conexao.FecharConexao();
            }
        }
        private void LimparSlots(ImageButton[] images, Label[] nomes, Label[] precos)
        {
            for (int i = 0; i < 12; i++)
            {
                images[i].Visible = false;
                nomes[i].Visible = false;
                precos[i].Visible = false;

                images[i].ImageUrl = "";
                nomes[i].Text = "";
                precos[i].Text = "";
            }
        }

        protected void SelecionarProduto(object sender, ImageClickEventArgs e)
        {
            ImageButton img = (ImageButton)sender;

            Session["produtoSelecionado"] = img.CommandArgument;

            
            lblPergunta.Text = "Deseja adicionar o produto ao carrinho?";
            pnlConfirmar.Visible = true;
        }

        protected void btnSim_Click(object sender, EventArgs e)
        {
            try
            {
                if (Session["id_cliente"] == null)
                {
                    lblPergunta.Text = "Você precisa estar logado para adicionar ao carrinho.";
                    return;
                }

                string idCliente = Session["id_cliente"].ToString();
                string idProd = Session["produtoSelecionado"].ToString();

                SqlCommand command = new SqlCommand();
                command.Connection = conexao.AbriConexao();

                command.CommandText =
                    "INSERT INTO carrinho (id_cliente, ID_prod, quantidade, preco) " +
                    "SELECT @idCliente, ID_prod, 1, preco_modelo_produto " +
                    "FROM produto WHERE ID_prod = @idProd";

                command.Parameters.AddWithValue("@idCliente", idCliente);
                command.Parameters.AddWithValue("@idProd", idProd);

                command.ExecuteNonQuery();

                lblPergunta.Text = "Produto adicionado ao carrinho!";
                btnSim.Visible = false;
                btnNao.Text = "OK";
            }
            catch (Exception ex)
            {
                lblPergunta.Text = "Erro: " + ex.Message;
            }
            finally
            {
                conexao.FecharConexao();
            }
        }

        

        protected void btnNao_Click(object sender, EventArgs e)
        {
            pnlConfirmar.Visible = false;
            btnSim.Visible = true;
            btnNao.Text = "Não";
        }

    }
}
