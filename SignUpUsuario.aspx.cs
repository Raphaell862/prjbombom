
using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

namespace lojaRoupasOnline
{
    public partial class SignUpUsuario : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            conexao = new Conexao(
                ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString
            );
        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            // Recupera os dados informados pelo usuário.
            string username = txtUsername.Text;
            string password = txtSenha.Text;
            string telefone = txtTelefone.Text;

            using (SqlCommand command = new SqlCommand())
            {
                command.Connection = conexao.AbriConexao();

                // Verifica se o nome de usuário ou telefone já estão cadastrados.
                command.CommandText = @"
                    SELECT COUNT(*)
                    FROM cliente
                    WHERE Username_cliente = @username
                    OR Numero_cliente = @telefone";

                command.Parameters.AddWithValue("@username", username);
                command.Parameters.AddWithValue("@telefone", telefone);

                int registrosEncontrados = (int)command.ExecuteScalar();

                if (registrosEncontrados > 0)
                {
                    txtUsername.Text = "Nome de usuário ou telefone já cadastrado.";
                    return;
                }

                // Insere os dados do novo cliente no banco de dados.
                command.Parameters.Clear();

                command.CommandText = @"
                    INSERT INTO cliente
                    VALUES (@username, @password, @telefone)";

                command.Parameters.AddWithValue("@username", username);
                command.Parameters.AddWithValue("@password", password);
                command.Parameters.AddWithValue("@telefone", telefone);

                command.ExecuteNonQuery();
            }
        }

        protected void btnLogar_Click1(object sender, EventArgs e)
        {
            Response.Redirect("loginUsuario.aspx");
        }
    }
}
