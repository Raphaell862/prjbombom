using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace lojaRoupasOnline
{
    public partial class main : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRedirecionarSignup_Click(object sender, EventArgs e)
        {
            Response.Redirect("SignUpUsuario.aspx");
        }

        protected void btnRedirecionarLogin_Click(object sender, EventArgs e)
        {
            Response.Redirect("loginUsuario.aspx");
        }

        protected void btnRedirecionarSignUpFuncionario_Click(object sender, EventArgs e)
        {
            Response.Redirect("signUpFuncionario.aspx");
        }

        protected void btnRedirecionarLoginFuncionario_Click(object sender, EventArgs e)
        {
            Response.Redirect("loginFuncionario.aspx");
        }
    }
}