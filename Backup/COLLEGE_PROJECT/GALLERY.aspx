<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/main.Master" CodeBehind="GALLERY.aspx.vb" Inherits="COLLEGE_PROJECT.GALLERY" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
        .style5
        {
            width: 100%;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="style5">
        <tr>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td style="text-align: center">
                <asp:DataList ID="DataList1" runat="server" DataKeyField="NAME" 
                    DataSourceID="SqlDataSource1" RepeatColumns="3" Width="1221px">
                    <ItemTemplate>
                        <asp:Image ID="Image2" runat="server" Height="163px" 
                            ImageUrl='<%# Eval("IMAGE") %>' Width="221px" />
                        <br />
                        <br />
                        NAME:
                        <asp:Label ID="NAMELabel" runat="server" Text='<%# Eval("NAME") %>' />
                        <br />
                        GENDER:
                        <asp:Label ID="GENDERLabel" runat="server" Text='<%# Eval("GENDER") %>' />
                        <br />
                        AGE:
                        <asp:Label ID="AGELabel" runat="server" Text='<%# Eval("AGE") %>' />
                        <br />
                        <br />
                    </ItemTemplate>
                </asp:DataList>
                <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                    ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                    SelectCommand="SELECT * FROM [member]"></asp:SqlDataSource>
            </td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
        </tr>
        <tr>
            <td>
                &nbsp;</td>
        </tr>
    </table>
</asp:Content>
