using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace lojaRoupasOnline
{
    public partial class WebForm2 : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);
        }

        protected void btnSalvar_Click(object sender, EventArgs e)
        {
            try
            {
                SqlCommand command = new SqlCommand();
                command.Connection = conexao.AbriConexao();

                command.CommandText = @"
            INSERT INTO produto 
            (nome_modelo_prod, Descricao_modelo_prod, Estoque_modelo_produto, 
             preco_modelo_produto, categoria_meninoOuMenina, categoria_generica, imagem_bin)
            VALUES 
            (@nome, @descricao, @estoque, @preco, @sexo, @categoria, @imagem)
        ";

                command.Parameters.AddWithValue("@nome", txtNome.Text);
                command.Parameters.AddWithValue("@descricao", txtDescricao.Text);
                command.Parameters.AddWithValue("@estoque", Convert.ToInt32(txtEstoque.Text));
                command.Parameters.AddWithValue("@preco", Convert.ToDecimal(txtPreco.Text));
                command.Parameters.AddWithValue("@sexo", ddlSexo.SelectedValue);
                command.Parameters.AddWithValue("@categoria", ddlCategoria.SelectedValue);

                // 🔥 Conversão de imagem Binária
                byte[] imagemBytes = null;

                if (fileImagem.HasFile)
                {
                    using (var br = new System.IO.BinaryReader(fileImagem.PostedFile.InputStream))
                    {
                        imagemBytes = br.ReadBytes(fileImagem.PostedFile.ContentLength);
                    }
                }

                command.Parameters.Add("@imagem", System.Data.SqlDbType.VarBinary).Value =
                    (object)imagemBytes ?? DBNull.Value;

                command.ExecuteNonQuery();

                lblMsg.ForeColor = System.Drawing.Color.Green;
                lblMsg.Text = "Produto inserido com sucesso!";
            }
            catch (Exception ex)
            {
                lblMsg.ForeColor = System.Drawing.Color.Red;
                lblMsg.Text = "Erro ao inserir: " + ex.Message;
            }
        }
    }
}
