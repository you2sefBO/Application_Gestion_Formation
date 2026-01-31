using DevExpress.Web;
using DevExpress.XtraPrinting.Native;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class DemandeFormation : System.Web.UI.Page
{
    protected int IdFormation;

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            if (Request.QueryString["id"] != null)
            {
                IdFormation = Convert.ToInt32(Request.QueryString["id"]);
                ViewState["IdFormation"] = IdFormation; // garder en mémoire
            }
        }
        else
        {
            if (ViewState["IdFormation"] != null)
                IdFormation = (int)ViewState["IdFormation"];
        }
    }

    protected void btnEnvoyerDemande_Click(object sender, EventArgs e)
    {
        int idEmploye = Convert.ToInt32(ddlEmploye.Value);
        int idFormation = Convert.ToInt32(ddlFormation.Value);
        int idSession = Convert.ToInt32(ddlFormation.Value);
        string description = txtMessage.Text;
        string priorite = ddlPriorite.Value.ToString();
        string connStr = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(connStr))
        {
            SqlCommand cmd = new SqlCommand("BesoinFormation_Inser", conn);
            cmd.CommandType = CommandType.StoredProcedure;

            cmd.Parameters.AddWithValue("@Description", description);
            cmd.Parameters.AddWithValue("@Date_Expression", DateTime.Now.Date); 
            cmd.Parameters.AddWithValue("@Est_Approuve", "En attente"); 
            cmd.Parameters.AddWithValue("@Priorite", priorite);
            cmd.Parameters.AddWithValue("@ID_Employe", idEmploye);
            cmd.Parameters.AddWithValue("@ID_Formation", idFormation);
            cmd.Parameters.AddWithValue("@ID_Session", idSession);

            conn.Open();
            cmd.ExecuteNonQuery();
        }

        // confirmation et fermeture du popup
        ClientScript.RegisterStartupScript(this.GetType(), "closePopup", "window.parent.popupWind.Hide(); alert('Votre demande a été envoyée !');", true);
    }

    protected void comboFormation_SelectedIndexChanged(object sender, EventArgs e)
    {
        ASPxComboBox ddlFormation = sender as ASPxComboBox;
        if (ddlFormation == null) return;

        // Mettre à jour le HiddenField pour le SqlDataSource
        int idFormation = Convert.ToInt32(ddlFormation.Value);
        HiddenFieldFormationID.Value = idFormation.ToString();

        // Récupérer le ComboBox Session dans la même ligne
        GridViewDataItemTemplateContainer container = ddlFormation.NamingContainer as GridViewDataItemTemplateContainer;
        if (container != null)
        {
            ASPxComboBox ddlSession = container.FindControl("ddlSession") as ASPxComboBox;
            if (ddlSession != null)
            {
                ddlSession.DataBind(); // Recharge les sessions filtrées
            }
        }
    }

}