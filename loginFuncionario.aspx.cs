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
    public partial class loginFuncionario : System.Web.UI.Page
    {
        private Conexao conexao;
        protected void Page_Load(object sender, EventArgs e)
        {
            // O comentário impróprio foi removido daqui.
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);
        }

        protected void Button1_Click(object sender, EventArgs e)
        {
            String username = txtUsername.Text;
            String password = txtSenha.Text;

            // 1. Uso de blocos 'using' para garantir o fechamento da conexão e dos recursos.
            // 2. USO DE CONSULTA PARAMETRIZADA para prevenir Injeção de SQL.
            using (SqlCommand command = new SqlCommand())
            {
                command.Connection = conexao.AbriConexao();
                command.CommandText = "SELECT id_Funcionario FROM Funcionario WHERE username_Funcionario = @username AND Senha_funcionario = @password";

                // Adicionando parâmetros de forma segura
                command.Parameters.AddWithValue("@username", username);
                command.Parameters.AddWithValue("@password", password);

                using (SqlDataReader dado = command.ExecuteReader())
                {
                    if (dado.Read())
                    {
                        Session["logadoFuncionario"] = "3";
                        Session["id_funcionario"] = dado["id_Funcionario"].ToString();
                        Session["username_Funcionario"] = username;

                        dado.Close();
                        conexao.FecharConexao();

                        Response.Redirect("painelFuncionario.aspx");
                    }

                    // Se não logou, fechar e continuar o fluxo.
                    if (!dado.IsClosed) dado.Close();
                }

                // Garantir o fechamento da conexão, caso o using do Reader não o tenha feito
                conexao.FecharConexao();
            }
        }


        // Mapeamento correto para o botão de cadastro (Button2)
        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("signUpFuncionario.aspx");
        }
    }
}