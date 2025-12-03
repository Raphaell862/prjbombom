using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lojaRoupasOnline
{
    public partial class signUpFuncionario : System.Web.UI.Page
    {
        private Conexao conexao;
        protected void Page_Load(object sender, EventArgs e)
        {
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);

        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            // 1. VERIFICAÇÃO DE USERNAME (USANDO PARÂMETROS E 'USING')
            using (SqlCommand command = new SqlCommand())
            {
                command.Connection = conexao.AbriConexao();

                // Consulta parametrizada para prevenir Injeção de SQL
                command.CommandText = "SELECT * FROM Funcionario WHERE Username_funcionario = @username";
                command.Parameters.AddWithValue("@username", txtUsername.Text);

                using (SqlDataReader dado = command.ExecuteReader())
                {
                    if (dado.HasRows)
                    {
                        txtUsername.Text = "Esse username já está sendo usado";
                        return;
                    }
                }

                conexao.FecharConexao();
            }

            using (SqlCommand command = new SqlCommand())
            {
                command.Connection = conexao.AbriConexao();

                command.CommandText = "INSERT INTO Funcionario (Username_funcionario, Senha_funcionario) VALUES (@username, @senha)";
                command.Parameters.AddWithValue("@username", txtUsername.Text);
                command.Parameters.AddWithValue("@senha", txtSenha.Text); 

                command.ExecuteNonQuery();

                conexao.FecharConexao();

            }
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            Response.Redirect("loginFuncionario.aspx");
        }
    }
}