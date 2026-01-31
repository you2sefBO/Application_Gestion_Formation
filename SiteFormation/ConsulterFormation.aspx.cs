using DevExpress.Web;
using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

public partial class ConsulterFormation : System.Web.UI.Page
{
    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            // bind domaines and all formations (default = toutes)
            lstDomaines.DataBind();
            SqlFormations.SelectParameters["Domaine"].DefaultValue = string.Empty; // toutes
            rptFormations.DataBind();
        }
    }

    protected void lstDomaines_SelectedIndexChanged(object sender, EventArgs e)
    {
        string domaine = lstDomaines.SelectedValue;
        SqlFormations.SelectParameters["Domaine"].DefaultValue = string.IsNullOrEmpty(domaine) ? string.Empty : domaine;
        rptFormations.DataBind();
    }
    protected void btnDemande_Init(object sender, EventArgs e)
    {
        ASPxButton btn = sender as ASPxButton;
        GridViewDataItemTemplateContainer container = btn.NamingContainer as GridViewDataItemTemplateContainer;

        if (container != null)
        {
            int idFormation = (int)DataBinder.Eval(container.DataItem, "ID_Formation");
            btn.ClientSideEvents.Click = $"function(s,e){{ DemandeFormation({idFormation}); }}";
        }
    }


    protected void btnToutAfficher_Click(object sender, EventArgs e)
    {
        lstDomaines.ClearSelection();

        SqlFormations.SelectParameters.Clear();
        SqlFormations.SelectCommand = @"
        SELECT F.ID_Formation, F.Titre, F.Domaine, F.Duree_Heures, F.Cout,
               Formateur.Nom_Prenom AS Nom_Formateur,
               CentreFormation.Nom AS Nom_Centre
        FROM Formation F
        LEFT JOIN Formateur ON Formateur.ID_Formateur = F.ID_Formateur
        LEFT JOIN CentreFormation ON CentreFormation.ID_Centre = F.ID_Centre
        ORDER BY F.Titre";

        rptFormations.DataSourceID = "SqlFormations";
        rptFormations.DataBind();
    }

}


