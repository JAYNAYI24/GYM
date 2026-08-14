Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.Configuration

Public Class LOGIN
    Inherits System.Web.UI.Page
    Dim con As New SqlConnection(WebConfigurationManager.ConnectionStrings("constr").ToString)
    Dim cmd As New SqlCommand
    Dim dr As SqlDataReader

    Protected Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        Try
            con.Open()
            cmd.Connection = con
            cmd.CommandText = "select * from register where EMAIL='" & email.Text & "' and PASSWORD='" & password.Text & "' "
            '   Session("email") = email.Text
            dr = cmd.ExecuteReader
            If dr.HasRows Then
                MsgBox("Login Successfully!!")
                Session("email") = email.Text
                Response.Redirect("~/MEMBER.aspx", False)
            Else
                MsgBox("Invalid Userame Or Password!!")
            End If
            con.Close()
        Catch ex As Exception
            MsgBox(ex.ToString)
        End Try
    End Sub

    Protected Sub email_TextChanged(ByVal sender As Object, ByVal e As EventArgs) Handles email.TextChanged

    End Sub
End Class