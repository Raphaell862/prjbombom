using System;
using System.Collections.Generic;
using System.Configuration;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Data;

namespace lojaRoupasOnline
{
    public partial class loginUsuario : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);
        }

        protected void BtnEnviar_Click(object sender, EventArgs e)
        {
            //Primeiro passo da conexão já é realizada pela classe conexão que está no web config
            SqlCommand comando = new SqlCommand();
            comando.Connection = conexao.AbriConexao();

            //tem que ver se o login ta certo
            comando.CommandText = "select * from cliente where Username_cliente ='" + txtUsername.Text + "' and Senha_cliente='" + txtSenha.Text + "'";
            SqlDataReader dado = comando.ExecuteReader();

            if (dado.HasRows == true)
            {
                dado.Close();

                comando.CommandText = "SELECT id_cliente FROM cliente WHERE Username_cliente = @Username AND Senha_cliente = @Senha";
                comando.Parameters.Clear();
                comando.Parameters.AddWithValue("@Username", txtUsername.Text);
                comando.Parameters.AddWithValue("@Senha", txtSenha.Text);

                SqlDataReader dr = comando.ExecuteReader();

                if (dr.Read())
                {
                    Session["logado"] = 1;
                    Session["id_cliente"] = dr["id_cliente"].ToString();

                    dr.Close();
                    Response.Redirect("paginaInicial.aspx");
                    return;
                }

                dr.Close();
            }

            conexao.FecharConexao();
        }

        protected void Button2_Click(object sender, EventArgs e)
        {
            Response.Redirect("SignUpUsuario.aspx");
        }
    }
}