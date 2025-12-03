using System.Data;
using System.Data.SqlClient;
using System.Web.DynamicData;

namespace lojaRoupasOnline
{
    public class Conexao
    {
        private SqlConnection connection;

        public Conexao(string connectionString)
        {
            connection = new SqlConnection();
            connection.ConnectionString = connectionString;
          //  string a = "a";
           
        }

        public SqlConnection AbriConexao()
        {
            if(connection.State != ConnectionState.Open)
            {
                connection.Open();
            }

            return connection;
        }

         public void FecharConexao()
        {
            if (connection.State == ConnectionState.Open)
            {
                connection.Close();
            }
        }
    }
}