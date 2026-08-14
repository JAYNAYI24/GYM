Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.Configuration

Public Class REGISTRATION
    Inherits System.Web.UI.Page
    Dim con As New SqlConnection(WebConfigurationManager.ConnectionStrings("constr").ToString)
    Dim cmd As New SqlCommand
    Dim dr As SqlDataReader

    Sub clear()
        name.Text = " "
        rbnfemale.Checked = False
        rbnmale.Checked = False
        b_o_d.Text = " "
        email.Text = " "
        password.Text = " "
        mobile.Text = " "
        address.Text = " "
    End Sub

    Protected Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        Try
            Dim sname As String = name.Text
            Dim gender As String
            If rbnmale.Checked = True Then
                gender = "male"
            ElseIf rbnfemale.Checked = True Then
                gender = "female"
            Else
                gender = ""
            End If
            Dim sb_o_d As String = b_o_d.Text
            Dim semail As String = email.Text
            Dim pass As String = password.Text
            Dim mno As String = mobile.Text
            Dim add As String = address.Text
            con.Open()
            cmd.Connection = con
            cmd.CommandText = "select * from register where EMAIL = '" & semail & "'"
            dr = cmd.ExecuteReader
            If dr.HasRows Then
                MsgBox("This Email is  Already Registered. Please take another Email!!")
            Else
                con.Close()
                con.Open()
                cmd.Connection = con
                cmd.CommandText = "insert into register values('" & sname & "','" & gender & "','" & sb_o_d & "', '" & semail & "','" & pass & "','" & mno & "','" & add & "')"

                cmd.ExecuteNonQuery()
                MsgBox("User Registred Successfully")
                clear()
                con.Close()
                Response.Redirect("~/LOGIN.aspx", False)
            End If
        Catch ex As Exception
            MsgBox(ex.ToString)
        End Try
    End Sub

    Protected Sub name_TextChanged(ByVal sender As Object, ByVal e As EventArgs) Handles name.TextChanged

    End Sub
End Class