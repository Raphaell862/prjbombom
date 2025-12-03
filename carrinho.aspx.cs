using lojaRoupasOnline;
using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;


using lojaRoupasOnline;
using System;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lojaRoupasOnline
{
    public partial class carrinho3 : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Inicializa a conexão
            conexao = new Conexao(System.Configuration.ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);

            if (!IsPostBack)
            {
                // Verifica se o usuário está logado
                if (Session["logado"] == null || Session["id_cliente"] == null)
                {
                    Response.Redirect("loginUsuario.aspx");
                    return;
                }

                CarregarCarrinho();
            }
        }

        private void CarregarCarrinho()
        {
            try
            {
                int idCliente = Convert.ToInt32(Session["id_cliente"]);
                string sql = @"SELECT c.ID_prod, p.nome_modelo_prod, c.quantidade, c.preco 
                               FROM carrinho c 
                               INNER JOIN produto p ON c.ID_prod = p.ID_prod 
                               WHERE c.id_cliente = @idCliente";

                SqlCommand cmd = new SqlCommand(sql, conexao.AbriConexao());
                cmd.Parameters.AddWithValue("@idCliente", idCliente);

                SqlDataAdapter da = new SqlDataAdapter(cmd);
                DataTable dt = new DataTable();
                da.Fill(dt);

                if (dt.Rows.Count == 0)
                {
                    lblVazio.Text = "Você ainda não colocou nenhum produto no carrinho :/";
                    lblTotal.Text = "";
                }
                else
                {
                    lblVazio.Text = "";

                    // Calcula o total da compra
                    decimal total = 0;
                    foreach (DataRow row in dt.Rows)
                    {
                        total += Convert.ToDecimal(row["preco"]) * Convert.ToInt32(row["quantidade"]);
                    }
                    lblTotal.Text = "Total da Compra: R$ " + total.ToString("N2");
                    Session["valor_total"] = total;
                }

                repeaterCarrinho.DataSource = dt;
                repeaterCarrinho.DataBind();
            }
            catch (Exception ex)
            {
                lblMensagemErro.Text = "Erro ao carregar carrinho: " + ex.Message;
            }
        }

        protected void RemoverItem(object sender, EventArgs e)
        {
            try
            {
                int idCliente = Convert.ToInt32(Session["id_cliente"]);
                int idProd = Convert.ToInt32(((Button)sender).CommandArgument);

                string sql = "DELETE FROM carrinho WHERE id_cliente = @idCliente AND ID_prod = @idProd";
                SqlCommand cmd = new SqlCommand(sql, conexao.AbriConexao());
                cmd.Parameters.AddWithValue("@idCliente", idCliente);
                cmd.Parameters.AddWithValue("@idProd", idProd);
                cmd.ExecuteNonQuery();

                CarregarCarrinho();
            }
            catch (Exception ex)
            {
                lblMensagemErro.Text = "Erro ao remover produto: " + ex.Message;
            }
        }

        protected void VoltarPagina(object sender, EventArgs e)
        {
            Response.Redirect("paginaInicial.aspx");
        }

        public void AdicionarProduto(int idProd, decimal preco)
        {
            try
            {
                int idCliente = Convert.ToInt32(Session["id_cliente"]);

                string sqlCheck = "SELECT quantidade FROM carrinho WHERE id_cliente=@idCliente AND ID_prod=@idProd";
                SqlCommand cmdCheck = new SqlCommand(sqlCheck, conexao.AbriConexao());
                cmdCheck.Parameters.AddWithValue("@idCliente", idCliente);
                cmdCheck.Parameters.AddWithValue("@idProd", idProd);
                object result = cmdCheck.ExecuteScalar();

                if (result != null)
                {
                    // Já existe, acumula quantidade
                    string sqlUpdate = "UPDATE carrinho SET quantidade = quantidade + 1 WHERE id_cliente=@idCliente AND ID_prod=@idProd";
                    SqlCommand cmdUpdate = new SqlCommand(sqlUpdate, conexao.AbriConexao());
                    cmdUpdate.Parameters.AddWithValue("@idCliente", idCliente);
                    cmdUpdate.Parameters.AddWithValue("@idProd", idProd);
                    cmdUpdate.ExecuteNonQuery();
                }
                else
                {
                    // Não existe, insere novo
                    string sqlInsert = "INSERT INTO carrinho (id_cliente, ID_prod, quantidade, preco) VALUES (@idCliente, @idProd, 1, @preco)";
                    SqlCommand cmdInsert = new SqlCommand(sqlInsert, conexao.AbriConexao());
                    cmdInsert.Parameters.AddWithValue("@idCliente", idCliente);
                    cmdInsert.Parameters.AddWithValue("@idProd", idProd);
                    cmdInsert.Parameters.AddWithValue("@preco", preco);
                    cmdInsert.ExecuteNonQuery();
                }

                CarregarCarrinho();
            }
            catch (Exception ex)
            {
                lblMensagemErro.Text = "Erro ao adicionar produto: " + ex.Message;
            }
        }

        protected void btnRedirecionar_Click(object sender, EventArgs e)
        {
            Response.Redirect("PaginaCompras.aspx");
        }
    }
}
