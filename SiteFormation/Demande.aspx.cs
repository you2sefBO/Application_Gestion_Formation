using DevExpress.Web;
using DevExpress.Web.Data;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class Demande : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btnAffecter_Click(object sender, EventArgs e)
    {
        ASPxButton btn = sender as ASPxButton;
        if (btn == null) return;

        GridViewDataItemTemplateContainer container = btn.NamingContainer as GridViewDataItemTemplateContainer;
        if (container == null) return;

        int idBesoin = Convert.ToInt32(GridDemande.GetRowValues(container.VisibleIndex, "ID_Besoin"));
        int idEmploye = Convert.ToInt32(GridDemande.GetRowValues(container.VisibleIndex, "ID_Employe"));
        int idFormation = Convert.ToInt32(GridDemande.GetRowValues(container.VisibleIndex, "ID_Formation"));

        string cs = ConfigurationManager.ConnectionStrings["ErpFormationConnectionString"].ConnectionString;
        using (SqlConnection conn = new SqlConnection(cs))
        using (SqlCommand cmd = new SqlCommand("Affecter_Employe_Formation", conn))
        {
            cmd.CommandType = CommandType.StoredProcedure;
            cmd.Parameters.AddWithValue("@ID_Besoin", idBesoin);
            cmd.Parameters.AddWithValue("@ID_Employe", idEmploye);
            cmd.Parameters.AddWithValue("@ID_Formation", idFormation);

            conn.Open();
            try
            {
                cmd.ExecuteNonQuery();
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", "alert('Employé affecté avec succès');", true);
            }
            catch (SqlException ex)
            {
                ScriptManager.RegisterStartupScript(this, this.GetType(), "alert", $"alert('{ex.Message}');", true);
            }
        }

        GridDemande.DataBind();
    }

    //protected void GridDemande_RowUpdating(object sender, DevExpress.Web.Data.ASPxDataUpdatingEventArgs e)
    //{
    //    int idFormation = Convert.ToInt32(e.NewValues["ID_Formation"]);
    //    HiddenFieldFormationID.Value = idFormation.ToString();

    //    sqlSession.DataBind(); // Recharge les sessions filtrées
    //    GridDemande.CancelEdit();
    //    e.Cancel = true;
    //}

    //protected void comboFormation_SelectedIndexChanged(object sender, EventArgs e)
    //{
    //    ASPxComboBox comboFormation = sender as ASPxComboBox;
    //    if (comboFormation == null) return;

    //    // Mettre à jour le HiddenField pour le SqlDataSource
    //    int idFormation = Convert.ToInt32(comboFormation.Value);
    //    HiddenFieldFormationID.Value = idFormation.ToString();

    //    // Récupérer le ComboBox Session dans la même ligne
    //    GridViewDataItemTemplateContainer container = comboFormation.NamingContainer as GridViewDataItemTemplateContainer;
    //    if (container != null)
    //    {
    //        ASPxComboBox comboSession = container.FindControl("comboSession") as ASPxComboBox;
    //        if (comboSession != null)
    //        {
    //            comboSession.DataBind(); // Recharge les sessions filtrées
    //        }
    //    }
    //}



}

