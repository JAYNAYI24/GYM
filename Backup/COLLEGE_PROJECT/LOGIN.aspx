<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/main.Master" CodeBehind="LOGIN.aspx.vb" Inherits="COLLEGE_PROJECT.LOGIN" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">

    .style5
    {
        width: 100%;
    }
        .style6
        {
            width: 543px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <h1 style="text-align: center; font-family: 'Bahnschrift Light'; font-style: normal; text-transform: uppercase; font-size: x-large">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </h1>
    <h1 style="text-align: center; font-family: 'Bahnschrift Light'; font-style: normal; text-transform: uppercase; font-size: x-large">
        &nbsp;</h1>
    <h1 style="text-align: center; font-family: 'Bahnschrift Light'; font-style: normal; text-transform: uppercase; font-size: x-large">&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; 
        &nbsp;LOGIN FORM&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp; </h1>
<p style="text-align: center; font-style: normal; text-transform: uppercase; font-family: 'Bahnschrift Light'">
    <table class="style5">
        <tr>
            <td class="style6" style="text-align: center; font-family: 'Bahnschrift Light'">
                EMAIL</td>
            <td>
                <asp:TextBox ID="email" runat="server" TextMode="Email" Width="236px"></asp:TextBox>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:RequiredFieldValidator ID="RequiredFieldValidator4" runat="server" 
                    ControlToValidate="email" ErrorMessage="* EMAIL IS REQUIRE" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        <tr>
            <td class="style6" style="text-align: center; font-family: 'Bahnschrift Light'">
                PASSWORD</td>
            <td>
                <asp:TextBox ID="password" runat="server" TextMode="Password" Width="236px"></asp:TextBox>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                <asp:RequiredFieldValidator ID="RequiredFieldValidator5" runat="server" 
                    ControlToValidate="password" ErrorMessage="* PASSWORD REQUIRE" ForeColor="Red"></asp:RequiredFieldValidator>
            </td>
        </tr>
        </table>
    </p>
    <p style="text-align: center; font-style: normal; text-transform: capitalize; font-family: 'Bahnschrift Light'; text-decoration: none;">
    &nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
        <asp:HyperLink ID="HyperLink1" runat="server" ForeColor="Black" 
            NavigateUrl="~/REGISTRATION.aspx">you don&#39;t have any account</asp:HyperLink>
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;</p>
    <p style="text-align: center; font-style: normal; text-transform: uppercase; font-family: 'Bahnschrift Light'">
        &nbsp;&nbsp;&nbsp;&nbsp; 
    &nbsp;<asp:Button ID="submit" runat="server" BackColor="#009900" BorderStyle="None" 
            ForeColor="White" Height="49px" Text="SUBMIT" Width="150px" />
    </p>
    <p style="text-align: center; font-style: normal; text-transform: uppercase; font-family: 'Bahnschrift Light'">
        <asp:Label ID="message" runat="server"></asp:Label>
    </p>
    <p>
        <br />
    </p>
    <p>
    </p>
    <p>
    </p>
</asp:Content>
