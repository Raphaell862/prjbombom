using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data.SqlClient;
using System.Drawing;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using static System.Net.Mime.MediaTypeNames;

namespace lojaRoupasOnline
{
    public partial class paginaCompras : System.Web.UI.Page
    {
        private Conexao conexao;
        protected void Page_Load(object sender, EventArgs e)
        {
            conexao = new Conexao(ConfigurationManager.ConnectionStrings["DataBase"].ConnectionString);

        }

        protected void btnSalvar_Click(object sender, EventArgs e)
        {
            decimal valorTotal = Convert.ToDecimal(Session["valor_total"]);

            string endereco = txtEndereco.Text;


            //string connString = System.Configuration.ConfigurationManager
                               //  .ConnectionStrings["conexao"]
                 //                .ConnectionString;

            SqlConnection con = conexao.AbriConexao();

            decimal valor_total = Convert.ToDecimal(Session["valor_total"]);


            string dataPedido = DateTime.Now.ToString("yyyy-MM-dd HH:mm:ss");

            string sql = $@"
                INSERT INTO pedido
                (data_pedido, valor_total_pedido, data_envio_pedido, data_engrega_pedido, endereco)
                VALUES
                ('{dataPedido}', {valorTotal.ToString().Replace(",", ".")}, NULL, NULL, '{endereco}')
                ";

            SqlCommand cmd = new SqlCommand(sql, con);

            cmd.ExecuteNonQuery();
            Session["status_pagamento"] = "Aprovado";

            string codigoTransacao = Guid.NewGuid().ToString().Replace("-", "").Substring(0, 12).ToUpper();
            Session["codigo_pagamento"] = codigoTransacao;

            Session["data_pagamento"] = DateTime.Now.ToString("dd/MM/yyyy HH:mm:ss");

            Response.Redirect("ConfirmacaoPagamento.aspx");
            con.Close();
        }
    }
    }
