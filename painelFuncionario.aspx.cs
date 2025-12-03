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
    public partial class painelFuncionarioaspx : System.Web.UI.Page
    {
        private Conexao conexao;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["logadoFuncionario"] == null || Session["logadoFuncionario"].ToString() != "3")
            {
                Response.Redirect("loginFuncionario.aspx");

            }
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);
            SqlCommand command = new SqlCommand();
            command.Connection = conexao.AbriConexao();
            command.CommandText = "SELECT id_Funcionario, Username_funcionario FROM Funcionario WHERE id_Funcionario = " + Session["id_funcionario"].ToString();
            SqlDataReader dr = command.ExecuteReader();
            if (Session["username_Funcionario"] != null)
                lblNomeFuncionario.Text = "Nome: " + Session["username_Funcionario"].ToString();

            if (Session["id_funcionario"] != null)
                lblIdFuncionario.Text = "Id: " + Session["id_funcionario"].ToString();
        }

        protected void btnAtenderReclamacoes_Click(object sender, EventArgs e)
        {
            Response.Redirect("suporteChatFuncionario.aspx");                           
        }

        protected void btnAbrirChamados_Click(object sender, EventArgs e)
        {
           Response.Redirect("WebForm2.aspx");
        }

        protected void btnMensagens_Click(object sender, EventArgs e)
        {
            Response.Redirect("edicaoProduto.aspx");
        }


        protected void btnSair_Click(object sender, EventArgs e)
        {
                Session["logadoFuncionario"] = null;
                Response.Redirect("loginFuncionario.aspx");
        }
    }
}