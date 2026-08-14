Imports System.Data
Imports System.Data.SqlClient
Imports System.Web.Configuration
Imports System.IO
Public Class MEMBER
    Inherits System.Web.UI.Page
    Dim con As New SqlConnection(WebConfigurationManager.ConnectionStrings("ConnectionString").ToString)
    Dim cmd As New SqlCommand
    Dim dt As DataTable
    Dim da As SqlDataAdapter

    Sub clear()
        name.Text = ""
        rbnfemale.Checked = False
        rbnmale.Checked = False
        age.Text = ""
    End Sub
    Protected Sub Page_Load(ByVal sender As Object, ByVal e As System.EventArgs) Handles Me.Load
        If Session("email") = "" Then
            MsgBox("you have to first login!!")
            Response.Redirect("~/LOGIN.aspx", False)
        Else
            MsgBox("you are welcome")
            user.Text = Session("email").ToString
        End If
        Try
            cmd.Connection = con
        Catch ex As Exception
            MsgBox(ex.Message)
        End Try
    End Sub

    Protected Sub submit_Click(sender As Object, e As EventArgs) Handles submit.Click
        Dim mname As String = name.Text
        Dim gender As String
        If rbnfemale.Checked = True Then
            gender = "female"
        ElseIf rbnmale.Checked = True Then
            gender = "male"
        Else
            gender = ""
        End If
        Dim mage As Integer = age.Text
        Dim f1 As String = Server.MapPath("~/image/")
        Dim a As String = ""
        If Not Directory.Exists(f1) Then
            Directory.CreateDirectory(f1)
        End If
        If FileUpload1.HasFile Then
            FileUpload1.SaveAs(f1 & Path.GetFileName(FileUpload1.FileName))
            a = "~/image/" & Path.GetFileName(FileUpload1.FileName)
            Try
                cmd.Connection = con
                cmd.CommandText = "insert into member values (' " & mname & " ',' " & gender & " ',' " & mage & " ','" & a & "')"
                con.Open()
                cmd.ExecuteNonQuery()
                message.Text = "record inserted successfully"
                clear()
                con.Close()
            Catch ex As Exception
                MsgBox(ex.Message)
            End Try
        End If
    End Sub

    Protected Sub rbnmale_CheckedChanged(ByVal sender As Object, ByVal e As EventArgs) Handles rbnmale.CheckedChanged

    End Sub
End Class