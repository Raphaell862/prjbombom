using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;
using System.Security.Cryptography.X509Certificates;
using System.Configuration;
namespace lojaRoupasOnline
{
    public partial class SignUpUsuario : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString); //nigger maldito
        }

        protected void btnEnviar_Click(object sender, EventArgs e)
        {
            //Primerio passo é conectar no servidor usando a classe sql connection. Concluído
            //Segundo passo é mandar o comando usando a classe sqlCommand. Concluído
        
            //Passo intermediário: Guardar as informações dos textbox em variaveis
            String username = txtUsername.Text;
            String password = txtSenha.Text;
            String telefone = txtTelefone.Text;

            SqlCommand command = new SqlCommand();
            command.Connection = conexao.AbriConexao(); //nigger maldito
            command.CommandText = "select * from cliente where Username_cliente ='" + username + "' or Numero_cliente = '" + telefone + "'";

            using (SqlDataReader reader = command.ExecuteReader())
            {
                if (reader.HasRows) // verifica se retornou alguma linha
                {
                    // EXISTE: username + senha + telefone já estão no banco
                    txtUsername.Text = "Esse já username já está sendo usado";
                    txtTelefone.Text = "Esse telefone já está registrado no sistema";
                    return;
                }
                
            }
            command.CommandText = "insert into cliente values('" + username + "', '" + password + "', '" + telefone + "')";
            
            command.ExecuteNonQuery();
            }


        protected void btnLogar_Click1(object sender, EventArgs e)
        {
            Response.Redirect("loginUsuario.aspx");
        }
    }
}