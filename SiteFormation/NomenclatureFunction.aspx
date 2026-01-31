<%@ Page Language="C#" AutoEventWireup="true" CodeFile="NomenclatureFunction.aspx.cs" Inherits="NomenclatureFunction" %>
<%@ Register Assembly="DevExpress.Web.v20.1, Version=20.1.4.0, Culture=neutral, PublicKeyToken=b88d1754d700e49a" Namespace="DevExpress.Web" TagPrefix="dx" %>


<!DOCTYPE html PUBLIC "-//W3C//DTD XHTML 1.0 Transitional//EN" "http://www.w3.org/TR/xhtml1/DTD/xhtml1-transitional.dtd">


<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <meta http-equiv="Content-Type" content="text/html; charset=utf-8" />
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div>
            <script type="text/javascript">

                function ShowValid() {


                    alert(100);
                }


</script>





<dx:ASPxTextBox ID="txNom" runat="server" Theme="Office365" Width="400px"></dx:ASPxTextBox>

            <dx:ASPxButton ID="btnok" runat="server" Text="Valider" Theme="Office365" Width="400px">
                <ClientSideEvents Click="ShowValid" />
            </dx:ASPxButton>
            
            <dx:ASPxDateEdit ID="datecal" runat="server"  Theme="Office365" Width="400px"></dx:ASPxDateEdit>

<dx:ASPxComboBox id="cmbRess"  runat="server"  Theme="Office365"  ValueField="ID_Employe"  TextField="Nom_Prenom" Width="400px" DataSourceID="SqlFunction">
     
</dx:ASPxComboBox>

<%--<dx:ASPxGridView ID="GridFuncrion" runat="server"  KeyFieldName="ID_Employe"  Theme="Office365"  Width="400px"
    
    DataSourceID="SqlFunction">

    <Columns>
        <dx:GridViewDataColumn FieldName="Nom_Prenom"></dx:GridViewDataColumn>
         <dx:GridViewDataColumn FieldName="Email"></dx:GridViewDataColumn>
    </Columns>
    <SettingsSearchPanel Visible="true" />
    <SettingsEditing Mode="Batch" />
</dx:ASPxGridView>--%>

<asp:SqlDataSource ID="SqlFunction" runat="server"
     ConnectionString="<%$ ConnectionStrings:ErpFormationConnectionString %>"

     SelectCommand="Employe_Select" SelectCommandType="StoredProcedure"
    InsertCommand="Employe_Inser" InsertCommandType="StoredProcedure"
     UpdateCommand="Employe_UpdateTest" UpdateCommandType="StoredProcedure"
    >
    <UpdateParameters>
        <asp:Parameter Name="Nom_Prenom" />
        <asp:Parameter Name="Email" />
        <asp:Parameter Name="ID_Employe" />
    </UpdateParameters>

</asp:SqlDataSource>
        </div>
    </form>
</body>
</html>