<%@ Page Title="Manage Properties" Language="C#" MasterPageFile="~/Admin.Master" AutoEventWireup="true" CodeFile="ManageProperties.aspx.cs" Inherits="EstateX.ManageProperties" %>

<asp:Content ID="Content1" ContentPlaceHolderID="AdminHead" runat="server">
    <style>
        .split-layout { display: grid; grid-template-columns: 360px 1fr; gap: 24px; align-items: start; }
        @media (max-width: 1000px) { .split-layout { grid-template-columns: 1fr; } }
        .card-box { background: #ffffff; border: 1px solid #e5e7eb; border-radius: 12px; padding: 22px; }
        .form-field { margin-bottom: 14px; }
        .form-field label { display: block; font-size: 12px; font-weight: 700; color: #374151; margin-bottom: 5px; }
        .form-input { width: 100%; padding: 8px 11px; border: 1px solid #d1d5db; border-radius: 6px; font-size: 13px; background: #fff; }
        .btn-primary { background: #2563eb; color: #fff; border: none; padding: 9px 16px; border-radius: 6px; font-size: 13px; font-weight: 600; cursor: pointer; }
        .btn-secondary { background: #f3f4f6; color: #374151; border: 1px solid #d1d5db; padding: 9px 14px; border-radius: 6px; font-size: 13px; font-weight: 600; cursor: pointer; }
        .property-table { width: 100%; border-collapse: collapse; }
        .property-table th { text-align: left; font-size: 11px; font-weight: 700; color: #6b7280; text-transform: uppercase; padding: 10px 12px; border-bottom: 1px solid #e5e7eb; }
        .property-table td { padding: 12px; font-size: 13px; border-bottom: 1px solid #f3f4f6; vertical-align: middle; }
        .status-pill { padding: 3px 9px; border-radius: 12px; font-size: 11px; font-weight: 700; }
        .status-pill.published { background: #d1fae5; color: #065f46; }
        .status-pill.pending { background: #fef3c7; color: #92400e; }
        .status-pill.sold { background: #e5e7eb; color: #374151; }
        .btn-sm-edit { background: #eff6ff; color: #2563eb; border: 1px solid #bfdbfe; padding: 4px 10px; border-radius: 5px; font-size: 12px; font-weight: 600; text-decoration: none; }
        .btn-sm-del { background: #fef2f2; color: #dc2626; border: 1px solid #fecaca; padding: 4px 10px; border-radius: 5px; font-size: 12px; font-weight: 600; text-decoration: none; margin-left: 4px; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="AdminMainContent" runat="server">
    <asp:Literal ID="litAlert" runat="server" />

    <div class="split-layout">
        <div class="card-box">
            <h2 style="font-size:16px; font-weight:800; margin-bottom:16px;">
                <asp:Literal ID="litFormTitle" runat="server" Text="Add New Property" />
            </h2>
            <asp:HiddenField ID="hfEditPropertyId" runat="server" />

            <div class="form-field">
                <label>Property Title <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtTitle" runat="server" CssClass="form-input" placeholder="e.g., Green Valley Apartment" />
                <asp:RequiredFieldValidator ID="rfvTitle" runat="server" ControlToValidate="txtTitle"
                    ErrorMessage="Property title is required." ValidationGroup="vgProperty" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Category <span style="color:#dc2626;">*</span></label>
                <asp:DropDownList ID="ddlCategory" runat="server" CssClass="form-input" DataTextField="CategoryName" DataValueField="CategoryId" />
                <asp:RequiredFieldValidator ID="rfvCat" runat="server" ControlToValidate="ddlCategory"
                    ErrorMessage="Please create/select a category first." ValidationGroup="vgProperty" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Price  <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtPrice" runat="server" CssClass="form-input" placeholder="2500000" />
                <asp:RequiredFieldValidator ID="rfvPrice" runat="server" ControlToValidate="txtPrice"
                    ErrorMessage="Price is required." ValidationGroup="vgProperty" Display="Dynamic" CssClass="val-error" />
                <asp:RegularExpressionValidator ID="revPrice" runat="server" ControlToValidate="txtPrice"
                    ValidationExpression="^\d+(\.\d{1,2})?$"
                    ErrorMessage="Enter a valid numeric price." ValidationGroup="vgProperty" Display="Dynamic" CssClass="val-error" />
                <asp:RangeValidator ID="rvPrice" runat="server" ControlToValidate="txtPrice"
                    MinimumValue="1" MaximumValue="999999999999" Type="Double"
                    ErrorMessage="Price must be at least  1." ValidationGroup="vgProperty" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Location <span style="color:#dc2626;">*</span></label>
                <asp:TextBox ID="txtLocation" runat="server" CssClass="form-input" placeholder="Kalawad Road, Rajkot" />
                <asp:RequiredFieldValidator ID="rfvLoc" runat="server" ControlToValidate="txtLocation"
                    ErrorMessage="Location is required." ValidationGroup="vgProperty" Display="Dynamic" CssClass="val-error" />
            </div>

            <div class="form-field">
                <label>Listing Type</label>
                <asp:DropDownList ID="ddlListingType" runat="server" CssClass="form-input">
                    <asp:ListItem Value="Sale" Text="Sale" />
                    <asp:ListItem Value="Rent" Text="Rent" />
                </asp:DropDownList>
            </div>

            <div class="form-field">
                <label>Status</label>
                <asp:DropDownList ID="ddlStatus" runat="server" CssClass="form-input">
                    <asp:ListItem Value="Published" Text="Published" />
                    <asp:ListItem Value="Pending" Text="Pending" />
                    <asp:ListItem Value="Sold" Text="Sold" />
                </asp:DropDownList>
            </div>

            <div class="form-field">
                <label>Property Image (.jpg, .png, .webp)</label>
                <asp:FileUpload ID="fuPropertyImage" runat="server" CssClass="form-input" />
                <asp:RegularExpressionValidator ID="revPropertyImage" runat="server"
                    ControlToValidate="fuPropertyImage"
                    ValidationExpression="^.*\.(jpg|JPG|jpeg|JPEG|png|PNG|webp|WEBP)$"
                    ErrorMessage="Only .jpg, .jpeg, .png, .webp files are allowed."
                    ValidationGroup="vgProperty" Display="Dynamic" CssClass="val-error" />
            </div>

            <div style="display:flex; gap:8px; margin-top:16px;">
                <asp:Button ID="btnSaveProperty" runat="server" Text="Save Property" CssClass="btn-primary"
                    ValidationGroup="vgProperty" OnClick="btnSaveProperty_Click" />
                <asp:Button ID="btnCancelEdit" runat="server" Text="Reset" CssClass="btn-secondary"
                    CausesValidation="false" OnClick="btnCancelEdit_Click" />
            </div>
        </div>

        <div class="card-box">
            <h2 style="font-size:16px; font-weight:800; margin-bottom:14px;">Property Catalog</h2>
            <div style="overflow-x:auto;">
                <table class="property-table">
                    <thead>
                        <tr>
                            <th>PHOTO</th>
                            <th>PROPERTY</th>
                            <th>CATEGORY</th>
                            <th>PRICE</th>
                            <th>LOCATION</th>
                            <th>STATUS</th>
                            <th style="text-align:right;">ACTIONS</th>
                        </tr>
                    </thead>
                    <tbody>
                        <asp:Repeater ID="rptProperties" runat="server" OnItemCommand="rptProperties_ItemCommand">
                            <ItemTemplate>
                                <tr>
                                    <td>
                                        <img src='<%# ResolveUrl(string.IsNullOrEmpty(Eval("ImageUrl") as string) ? "https://images.unsplash.com/photo-1512917774080-9991f1c4c750?w=200" : Eval("ImageUrl").ToString()) %>'
                                             alt="Property"
                                             style="width:48px; height:48px; object-fit:cover; border-radius:8px; border:1px solid #e5e7eb; display:block;" />
                                    </td>
                                    <td style="font-weight:700; color:#111827;"><%#: Eval("Title") %></td>
                                    <td><%#: Eval("CategoryName") %></td>
                                    <td><%# Eval("Price", "{0:N0}") %></td>
                                    <td><%#: Eval("Location") %></td>
                                    <td><span class='status-pill <%# Eval("Status").ToString().ToLower() %>'><%#: Eval("Status") %></span></td>
                                    <td style="text-align:right; white-space:nowrap;">
                                        <asp:LinkButton ID="btnEdit" runat="server" CssClass="btn-sm-edit"
                                            CommandName="EditProp" CommandArgument='<%# Eval("PropertyId") %>' CausesValidation="false">Edit</asp:LinkButton>
                                        <asp:LinkButton ID="btnDelete" runat="server" CssClass="btn-sm-del"
                                            CommandName="DeleteProp" CommandArgument='<%# Eval("PropertyId") %>' CausesValidation="false"
                                            OnClientClick="return confirm('Delete this property permanently?');">Delete</asp:LinkButton>
                                    </td>
                                </tr>
                            </ItemTemplate>
                        </asp:Repeater>
                        <asp:PlaceHolder ID="phEmptyProps" runat="server" Visible="false">
                            <tr>
                                <td colspan="7" style="text-align:center; padding:24px; color:#6b7280;">No properties found. Use the form on the left to add one.</td>
                            </tr>
                        </asp:PlaceHolder>
                    </tbody>
                </table>
            </div>
        </div>
    </div>
</asp:Content>
