<%@ Page Title="" Language="vb" AutoEventWireup="false" MasterPageFile="~/main.Master" CodeBehind="MEMBER.aspx.vb" Inherits="COLLEGE_PROJECT.MEMBER" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style type="text/css">
    .style5
    {
        width: 100%;
    }
    .style6
    {
        width: 536px;
    }
</style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <table class="style5">
    <tr>
        <td style="text-align: right">
            HELLO&nbsp;
            <asp:Label ID="user" runat="server" Font-Size="Large" ForeColor="#009900"></asp:Label>
        </td>
    </tr>
    <tr>
        <td style="text-align: center">
            <asp:Label ID="Label1" runat="server" Font-Size="X-Large" ForeColor="#009900" 
                Text="MEMBER 'S INFORMATION"></asp:Label>
        </td>
    </tr>
    <tr>
        <td style="text-align: center">
            <table class="style5">
                <tr>
                    <td class="style6" style="text-align: center">
                        NAME</td>
                    <td>
                        <asp:TextBox ID="name" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="style6" style="text-align: center">
                        GENDER</td>
                    <td>
                        <asp:RadioButton ID="rbnmale" runat="server" Text="MALE" GroupName="gender" />
&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;&nbsp;
                        <asp:RadioButton ID="rbnfemale" runat="server" Text="FEMALE" 
                            GroupName="gender" />
                    </td>
                </tr>
                <tr>
                    <td class="style6" style="text-align: center">
                        AGE</td>
                    <td>
                        <asp:TextBox ID="age" runat="server"></asp:TextBox>
                    </td>
                </tr>
                <tr>
                    <td class="style6" style="text-align: center">
                        IMAGE</td>
                    <td>
                        <asp:FileUpload ID="FileUpload1" runat="server" />
                    </td>
                </tr>
                <tr>
                    <td class="style6" style="text-align: center">
                        &nbsp;</td>
                    <td>
                        &nbsp;</td>
                </tr>
            </table>
        </td>
    </tr>
    <tr>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td style="text-align: center">
            <asp:Button ID="submit" runat="server" BackColor="#009900" BorderStyle="None" 
                ForeColor="White" Height="45px" Text="SUBMIT" Width="147px" />
        </td>
    </tr>
    <tr>
        <td style="text-align: center">
            <asp:Label ID="message" runat="server"></asp:Label>
        </td>
    </tr>
    <tr>
        <td>
            &nbsp;</td>
    </tr>
    <tr>
        <td>
            <asp:GridView ID="GridView1" runat="server" AutoGenerateColumns="False" 
                CellPadding="4" DataKeyNames="NAME" DataSourceID="SqlDataSource1" 
                ForeColor="#333333" GridLines="None">
                <AlternatingRowStyle BackColor="White" />
                <Columns>
                    <asp:CommandField ShowDeleteButton="True" ShowEditButton="True" />
                    <asp:BoundField DataField="NAME" HeaderText="NAME" ReadOnly="True" 
                        SortExpression="NAME" />
                    <asp:BoundField DataField="GENDER" HeaderText="GENDER" 
                        SortExpression="GENDER" />
                    <asp:BoundField DataField="AGE" HeaderText="AGE" SortExpression="AGE" />
                    <asp:ImageField DataImageUrlField="IMAGE" HeaderText="member_IMAGE">
                        <ControlStyle Height="200px" Width="200px" />
                        <ItemStyle Height="200px" Width="200px" />
                    </asp:ImageField>
                </Columns>
                <EditRowStyle BackColor="#7C6F57" />
                <FooterStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <HeaderStyle BackColor="#1C5E55" Font-Bold="True" ForeColor="White" />
                <PagerStyle BackColor="#666666" ForeColor="White" HorizontalAlign="Center" />
                <RowStyle BackColor="#E3EAEB" />
                <SelectedRowStyle BackColor="#C5BBAF" Font-Bold="True" ForeColor="#333333" />
                <SortedAscendingCellStyle BackColor="#F8FAFA" />
                <SortedAscendingHeaderStyle BackColor="#246B61" />
                <SortedDescendingCellStyle BackColor="#D4DFE1" />
                <SortedDescendingHeaderStyle BackColor="#15524A" />
            </asp:GridView>
            <asp:SqlDataSource ID="SqlDataSource1" runat="server" 
                ConflictDetection="CompareAllValues" 
                ConnectionString="<%$ ConnectionStrings:ConnectionString %>" 
                DeleteCommand="DELETE FROM [member] WHERE [NAME] = @original_NAME AND [GENDER] = @original_GENDER AND [AGE] = @original_AGE AND [IMAGE] = @original_IMAGE" 
                InsertCommand="INSERT INTO [member] ([NAME], [GENDER], [AGE], [IMAGE]) VALUES (@NAME, @GENDER, @AGE, @IMAGE)" 
                OldValuesParameterFormatString="original_{0}" 
                SelectCommand="SELECT * FROM [member]" 
                UpdateCommand="UPDATE [member] SET [GENDER] = @GENDER, [AGE] = @AGE, [IMAGE] = @IMAGE WHERE [NAME] = @original_NAME AND [GENDER] = @original_GENDER AND [AGE] = @original_AGE AND [IMAGE] = @original_IMAGE">
                <DeleteParameters>
                    <asp:Parameter Name="original_NAME" Type="String" />
                    <asp:Parameter Name="original_GENDER" Type="String" />
                    <asp:Parameter Name="original_AGE" Type="Int32" />
                    <asp:Parameter Name="original_IMAGE" Type="String" />
                </DeleteParameters>
                <InsertParameters>
                    <asp:Parameter Name="NAME" Type="String" />
                    <asp:Parameter Name="GENDER" Type="String" />
                    <asp:Parameter Name="AGE" Type="Int32" />
                    <asp:Parameter Name="IMAGE" Type="String" />
                </InsertParameters>
                <UpdateParameters>
                    <asp:Parameter Name="GENDER" Type="String" />
                    <asp:Parameter Name="AGE" Type="Int32" />
                    <asp:Parameter Name="IMAGE" Type="String" />
                    <asp:Parameter Name="original_NAME" Type="String" />
                    <asp:Parameter Name="original_GENDER" Type="String" />
                    <asp:Parameter Name="original_AGE" Type="Int32" />
                    <asp:Parameter Name="original_IMAGE" Type="String" />
                </UpdateParameters>
            </asp:SqlDataSource>
            <br />
        </td>
    </tr>
    <tr>
        <td>
            &nbsp;</td>
    </tr>
</table>
</asp:Content>
