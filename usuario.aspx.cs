using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

namespace lojaRoupasOnline
{
    public partial class EditarCliente : System.Web.UI.Page
    {
        private Conexao conexao;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["logado"] == null || Session["id_cliente"] == null)
            {
                Response.Redirect("loginUsuario.aspx");
            }

            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);

            if (!IsPostBack)
            {
                CarregarDadosCliente();
            }
        }

        private void CarregarDadosCliente()
        {
            int idCliente = Convert.ToInt32(Session["id_cliente"]);
            SqlCommand comando = new SqlCommand("SELECT Username_cliente, Senha_cliente, Numero_cliente FROM cliente WHERE id_cliente=@id", conexao.AbriConexao());
            comando.Parameters.AddWithValue("@id", idCliente);

            SqlDataReader dr = comando.ExecuteReader();
            if (dr.Read())
            {
                txtUsername.Text = dr["Username_cliente"].ToString();
                txtSenha.Text = dr["Senha_cliente"].ToString();
                txtNumero.Text = dr["Numero_cliente"].ToString();
            }
            dr.Close();
            conexao.FecharConexao();
        }

        protected void btnAtualizar_Click(object sender, EventArgs e)
        {
            int idCliente = Convert.ToInt32(Session["id_cliente"]);

            SqlCommand comando = new SqlCommand("UPDATE cliente SET Username_cliente=@username, Senha_cliente=@senha, Numero_cliente=@numero WHERE id_cliente=@id", conexao.AbriConexao());
            comando.Parameters.AddWithValue("@username", txtUsername.Text);
            comando.Parameters.AddWithValue("@senha", txtSenha.Text);
            comando.Parameters.AddWithValue("@numero", txtNumero.Text);
            comando.Parameters.AddWithValue("@id", idCliente);

            comando.ExecuteNonQuery();
            conexao.FecharConexao();

            Response.Write("<script>alert('Dados atualizados com sucesso!');</script>");
        }
        protected void Button2_Click(object sender, EventArgs e)
        {
            Session["logado"] = null;
            Response.Redirect("paginaInicial.aspx");
        }
    }
}
