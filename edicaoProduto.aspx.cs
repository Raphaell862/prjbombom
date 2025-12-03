using System;
using System.Data;
using System.Data.SqlClient;
using System.IO;
using System.Web.UI;

namespace lojaRoupasOnline
{
    public partial class edicaoProduto : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            conexao = new Conexao(System.Configuration.ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);

            if (!IsPostBack)
            {
                CarregarProdutos();
            }
        }

        private void CarregarProdutos()
        {
            try
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM produto", conexao.AbriConexao()))
                {
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);
                    gvProdutos.DataSource = dt;
                    gvProdutos.DataBind();
                }
            }
            finally
            {
                conexao.FecharConexao();
            }
        }

        protected void gvProdutos_SelectedIndexChanged(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(gvProdutos.SelectedDataKey.Value);
            hfIDProduto.Value = id.ToString();

            try
            {
                using (SqlCommand cmd = new SqlCommand("SELECT * FROM produto WHERE ID_prod=@ID", conexao.AbriConexao()))
                {
                    cmd.Parameters.AddWithValue("@ID", id);
                    SqlDataAdapter da = new SqlDataAdapter(cmd);
                    DataTable dt = new DataTable();
                    da.Fill(dt);

                    if (dt.Rows.Count > 0)
                    {
                        var dr = dt.Rows[0];
                        txtNome.Text = dr["nome_modelo_prod"].ToString();
                        txtDescricao.Text = dr["Descricao_modelo_prod"].ToString();
                        txtEstoque.Text = dr["Estoque_modelo_produto"].ToString();
                        txtPreco.Text = dr["preco_modelo_produto"].ToString();
                        ddlMF.SelectedValue = dr["categoria_meninoOuMenina"].ToString();
                        ddlCategoria.SelectedValue = dr["categoria_generica"].ToString();
                        pnlEditar.Visible = true;
                    }
                }
            }
            finally
            {
                conexao.FecharConexao();
            }
        }

        protected void btnSalvar_Click(object sender, EventArgs e)
        {
            int id = Convert.ToInt32(hfIDProduto.Value);
            byte[] imagemBytes = null;

            if (fuImagem.HasFile)
            {
                using (BinaryReader br = new BinaryReader(fuImagem.PostedFile.InputStream))
                {
                    imagemBytes = br.ReadBytes(fuImagem.PostedFile.ContentLength);
                }
            }

            try
            {
                using (SqlCommand cmd = new SqlCommand(@"
                    UPDATE produto 
                    SET nome_modelo_prod=@nome, 
                        Descricao_modelo_prod=@desc, 
                        Estoque_modelo_produto=@estoque, 
                        preco_modelo_produto=@preco, 
                        categoria_meninoOuMenina=@mf, 
                        categoria_generica=@cat, 
                        imagem_bin=@img 
                    WHERE ID_prod=@ID", conexao.AbriConexao()))
                {
                    cmd.Parameters.AddWithValue("@nome", txtNome.Text);
                    cmd.Parameters.AddWithValue("@desc", txtDescricao.Text);
                    cmd.Parameters.AddWithValue("@estoque", Convert.ToInt32(txtEstoque.Text));
                    cmd.Parameters.AddWithValue("@preco", Convert.ToDecimal(txtPreco.Text));
                    cmd.Parameters.AddWithValue("@mf", ddlMF.SelectedValue);
                    cmd.Parameters.AddWithValue("@cat", ddlCategoria.SelectedValue);
                    cmd.Parameters.AddWithValue("@ID", id);
                    cmd.Parameters.AddWithValue("@img", (object)imagemBytes ?? DBNull.Value);

                    cmd.ExecuteNonQuery();
                }

                lblMensagem.Text = "Produto atualizado com sucesso!";
                lblMensagem.CssClass = "success";
                CarregarProdutos();
                pnlEditar.Visible = false;
            }
            finally
            {
                conexao.FecharConexao();
            }
        }
    }
}
