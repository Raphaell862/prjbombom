using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Linq;
using System.Text;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lojaRoupasOnline
{

    public partial class suporteChatFuncionario : System.Web.UI.Page
    {
        private Conexao conexao;
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["logadoFuncionario"] == null || Session["logadoFuncionario"].ToString() != "3")
            {
                Response.Redirect("loginFuncionario.aspx");

            }
            CriarBotoes();
        }


        private void CriarBotoes()
        {
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);

            SqlCommand command = new SqlCommand();
            command.Connection = conexao.AbriConexao();

            string sql = "SELECT C.Username_cliente, C.id_cliente, R.id_reclamacao FROM Reclamacoes AS R INNER JOIN Cliente AS C ON C.id_cliente = R.id_cliente";

            command.CommandText = sql;
            SqlDataReader dr = command.ExecuteReader();

            listaTickets.Controls.Clear();

            int i = 0;
            while (i < 25)
            {
                if (dr.Read())
                {
                    Button btnAtender = new Button();
                    btnAtender.CssClass = "btnAcao";
                    btnAtender.Style["width"] = "100%";

                    btnAtender.Text =
                        " Nome do Cliente: " + dr["Username_cliente"].ToString() +
                        " ID do Cliente: " + dr["id_cliente"].ToString();

                    // guarda ID do cliente
                    btnAtender.CommandArgument = dr["id_cliente"].ToString();
                    btnAtender.ID = "btn_" + i;

                    btnAtender.Click += BtnAtender_Click;

                    listaTickets.Controls.Add(btnAtender);
                }
                i++;
            }
            conexao.FecharConexao();
        }

        protected void BtnAtender_Click(object sender, EventArgs e)
        {
            Button btn = (Button)sender;

            string idCliente = btn.CommandArgument;

            Session["id_Cliente"] = idCliente;

            Response.Redirect("chatFuncionario.aspx");
        }


    }
}