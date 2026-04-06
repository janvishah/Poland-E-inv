<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform">
<xsl:output omit-xml-declaration="no" />
<xsl:output method="xml" />
<xsl:template match="DATA_DS">
<xsl:for-each select="G_HDR">
<xsl:if test="TRX_TYPE='INV' or TRX_TYPE='CM'">
<Invoice
xmlns="urn:pagero:PageroUniversalFormat:Invoice:1.0"
xmlns:cac="urn:pagero:CommonAggregateComponents:1.0"
xmlns:cbc="urn:oasis:names:specification:ubl:schema:xsd:CommonBasicComponents-2"
xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
xmlns:xsd="http://www.w3.org/2001/XMLSchema"
xmlns:puf="urn:pagero:ExtensionComponent:1.0"
xmlns:ext="urn:oasis:names:specification:ubl:schema:xsd:CommonExtensionComponents-2">

<ext:UBLExtensions>
<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:RestrictedInformation</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:RestrictedInformation>
<puf:Key>Place of Issue</puf:Key>
<puf:Value></puf:Value>
</puf:RestrictedInformation>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>


<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:RestrictedInformation</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:RestrictedInformation>
<puf:Key>fp</puf:Key>
<puf:Value></puf:Value>
</puf:RestrictedInformation>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>


<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:RestrictedInformation</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:RestrictedInformation>
<puf:Key>PrefiksPodatnika</puf:Key>
<puf:Value>PL</puf:Value>
</puf:RestrictedInformation>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>


<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:RestrictedInformationParty</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:RestrictedInformationParty>
<puf:Key>JST-recipient</puf:Key>
<puf:Value>2</puf:Value>
</puf:RestrictedInformationParty>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>


<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:RestrictedInformationParty</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:RestrictedInformationParty>
<puf:Key>GV-recipient</puf:Key>
<puf:Value>2</puf:Value>
</puf:RestrictedInformationParty>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>
</ext:UBLExtensions>

<cbc:CustomizationID>urn:pagero.com:puf:billing:2.0</cbc:CustomizationID>
<cbc:ProfileID>urn:pagero.com:puf:billing:1.0</cbc:ProfileID>
<cbc:ID>
<xsl:value-of select="TRX_NUMBER"/>
</cbc:ID>
<cbc:IssueDate>
<xsl:value-of select="TRX_DATE"/>
</cbc:IssueDate>
<cbc:DueDate>
<xsl:value-of select="DUE_DATE"/>
</cbc:DueDate>
<cbc:InvoiceTypeCode>
<xsl:value-of select="INV_TYPE_CODE"/>
</cbc:InvoiceTypeCode>

<cbc:DocumentCurrencyCode>
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</cbc:DocumentCurrencyCode>
<xsl:if test="TAX_CURR_CODE != INVOICE_CURRENCY_CODE">
<cbc:TaxCurrencyCode>
<xsl:value-of select="TAX_CURR_CODE"/>
</cbc:TaxCurrencyCode>
</xsl:if>

<xsl:if test="TRX_TYPE='CM'">
<!--  Reference to invoice being corrected  -->
<cac:BillingReference>
<cac:InvoiceDocumentReference>
<ext:UBLExtensions>
<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:BillingReferenceExtension</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:BillingReferenceExtension>
<!--  Reference to the KSeF reference number of the referenced invoice (DaneFaKorygowanej/NrKSeFFaKorygowanej)  -->
<puf:ClearanceID>
<xsl:value-of select="ORIG_TRX_CLEARANCE_ID"/>
</puf:ClearanceID>
<puf:RestrictedInformation>
<!--  Type of correction (TypKorekty) -->
<puf:Key>correctionType</puf:Key>
<puf:Value>3</puf:Value>
</puf:RestrictedInformation>
<!--  Reason for correction (PrzyczynaKorekty)  -->
<cbc:Note>
<xsl:value-of select="correction_reason"/>
</cbc:Note>
</puf:BillingReferenceExtension>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>
</ext:UBLExtensions>
<!--  Billing reference ID. The Invoice number of the original invoice that the correction is related to (DaneFaKorygowanej/NrFaKorygowanej)  -->
<cbc:ID>
<xsl:value-of select="ORIG_CUSTOMER_TRX_NUMBER"/>
</cbc:ID>
<!--  Billing reference Issue Date. The Issue date of the original invoice that the correction is related to (DaneFaKorygowanej/DataWystFaKorygowanej)  -->
<cbc:IssueDate>
<xsl:value-of select="ORIG_CUSTOMER_TRX_DATE"/>
</cbc:IssueDate>
</cac:InvoiceDocumentReference>
</cac:BillingReference>
</xsl:if>



<cac:AccountingSupplierParty>
<cac:Party>
<xsl:if test="GLN_number != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:text>0088</xsl:text>
</xsl:attribute>
<xsl:value-of select="GLN_number"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>

<xsl:if test="GLN_number != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:text>PL:BDO</xsl:text>
</xsl:attribute>
<xsl:value-of select="''"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>

<xsl:if test="GLN_number != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:text>PL:REGON</xsl:text>
</xsl:attribute>
<xsl:value-of select="''"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>

<xsl:if test="GLN_number != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:text>PL:KRS</xsl:text>
</xsl:attribute>
<xsl:value-of select="''"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>

<cac:PostalAddress>
<cbc:StreetName>
<xsl:value-of select="LE_ADD1"/>
</cbc:StreetName>
<cbc:CityName>
<xsl:value-of select="LE_CITY"/>
</cbc:CityName>
<cbc:PostalZone>
<xsl:value-of select="LE_POSTCODE"/>
</cbc:PostalZone>
<xsl:if test="LE_SUBENTITY_CODE != ''">
<cbc:CountrySubentityCode>
<xsl:value-of select="LE_SUBENTITY_CODE"/>
</cbc:CountrySubentityCode>
</xsl:if>

<cac:Country>
<cbc:IdentificationCode>
<xsl:value-of select="LE_COUNTRY_CODE"/>
</cbc:IdentificationCode>
</cac:Country>
</cac:PostalAddress>

<xsl:if test="SST_REGISTRATION_NUMBER != ''">
<cac:PartyTaxScheme>
<cbc:CompanyID>
<xsl:value-of select="SST_REGISTRATION_NUMBER"/>
</cbc:CompanyID>
<cac:TaxScheme>
<cbc:ID>
<xsl:text>VAT</xsl:text>
</cbc:ID>
</cac:TaxScheme>
</cac:PartyTaxScheme>
</xsl:if>

<xsl:if test="TTX_NUMBER != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:text>MY:TTX</xsl:text>
</xsl:attribute>
<xsl:value-of select="TTX_NUMBER"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>
<xsl:if test="LE_NAME != ''">
<cac:PartyName>
<cbc:Name>
<xsl:value-of select="LE_NAME"/>
</cbc:Name>
</cac:PartyName>
</xsl:if>


<cac:PartyLegalEntity>
<cbc:RegistrationName>
<xsl:value-of select="REGISTERED_NAME"/>
</cbc:RegistrationName>
</cac:PartyLegalEntity>

</cac:Party>
</cac:AccountingSupplierParty>

<cac:AccountingCustomerParty>

<cbc:SupplierAssignedAccountID>
<xsl:value-of select="BILL_TO_CUSTNO" />
</cbc:SupplierAssignedAccountID>

<cac:Party>
<xsl:if test="BILL_TIN_NUMBER != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:text>0088</xsl:text>
</xsl:attribute>
<xsl:value-of select="BILL_TIN_NUMBER"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>

<cac:PostalAddress>
<xsl:if test="BILL_TO_ADDR1 != ''">
<cbc:StreetName>
<xsl:value-of select="BILL_TO_ADDR1"/>
</cbc:StreetName>
</xsl:if>
<xsl:if test="BILL_TO_ADDR2 != ''">
<cbc:BuildingNumber>
<xsl:value-of select="BILL_TO_ADDR2"/>
</cbc:BuildingNumber>
</xsl:if>
<cbc:CityName>
<xsl:value-of select="BILL_TO_CITY"/>
</cbc:CityName>
<xsl:if test="BILL_TO_POSTCODE != ''">
<cbc:PostalZone>
<xsl:value-of select="BILL_TO_POSTCODE"/>
</cbc:PostalZone>
</xsl:if>
<xsl:if test="BILL_SUBENTITY_CODE != ''">
<cbc:CountrySubentityCode>
<xsl:value-of select="BILL_SUBENTITY_CODE"/>
</cbc:CountrySubentityCode>
</xsl:if>
<cac:Country>
<cbc:IdentificationCode>
<xsl:value-of select="BILL_TO_COUNTRY_CODE"/>
</cbc:IdentificationCode>

</cac:Country>
</cac:PostalAddress>


<xsl:if test="BILL_SST_REGISTRATION_NUMBER != ''">
<cac:PartyTaxScheme>
<cbc:CompanyID>
<xsl:value-of select="BILL_SST_REGISTRATION_NUMBER"/>
</cbc:CompanyID>
<cac:TaxScheme>
<cbc:ID>
<xsl:text>VAT</xsl:text>
</cbc:ID>
</cac:TaxScheme>
</cac:PartyTaxScheme>
</xsl:if>

<cac:PartyLegalEntity>
<cbc:RegistrationName>
<xsl:value-of select="BILL_TO_ADDR1_ORIGINAL"/>
</cbc:RegistrationName>
</cac:PartyLegalEntity>
</cac:Party>

<cac:AccountingContact>
<xsl:if test="le_telephone != ''">
<cbc:Telephone>
<xsl:value-of select="le_telephone"/>
</cbc:Telephone>
</xsl:if>
<xsl:if test="LE_ELECTRONIC_MAIL != ''">
<cbc:ElectronicMail>
<xsl:value-of select="LE_ELECTRONIC_MAIL"/>
</cbc:ElectronicMail>
</xsl:if>
</cac:AccountingContact>
</cac:AccountingCustomerParty>

<cac:Delivery>
<xsl:if test="ACTUAL_DEL_DATE != ''">
<cbc:ActualDeliveryDate>
<xsl:value-of select="ACTUAL_DEL_DATE"/>
</cbc:ActualDeliveryDate>
</xsl:if>
</cac:Delivery>

<xsl:if test="PAYMENT_MEANS_CODE != '' and BANK_ACCOUNT_NUM != ''">
<cac:PaymentMeans>
<cbc:PaymentMeansCode>
<xsl:value-of select="PAYMENT_MEANS_CODE"/>
</cbc:PaymentMeansCode>
<cac:PayeeFinancialAccount>
<cbc:ID>
<xsl:value-of select="BANK_ACCOUNT_NUM"/>
</cbc:ID>
<xsl:if test="BANK_ACCOUNT_NAME != ''">
<cbc:Name>
<xsl:value-of select="BANK_ACCOUNT_NAME"/>
</cbc:Name>
</xsl:if>
<cac:FinancialInstitutionBranch>
<cbc:ID>
<xsl:value-of select="EFT_SWIFT_CODE"/>
</cbc:ID>
</cac:FinancialInstitutionBranch>
</cac:PayeeFinancialAccount>
</cac:PaymentMeans>
</xsl:if>

<cac:TaxTotal>
<cbc:TaxAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_LINE_TAX_AMT, "0.00")'/>
</cbc:TaxAmount>
<cac:TaxSubtotal>

<xsl:if test="TAX_CURR_CODE != INVOICE_CURRENCY_CODE">
<ext:UBLExtensions>
<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:TaxSubtotalExtension</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:TaxSubtotalExtension>
<puf:TaxCurrencyTaxableAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="TAX_CURR_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_LINE_AMT_LCY, "0.00")'/>
</puf:TaxCurrencyTaxableAmount>
<puf:TaxCurrencyTaxAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="TAX_CURR_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_LINE_TAX_AMT_LCY, "0.00")'/>
</puf:TaxCurrencyTaxAmount>
</puf:TaxSubtotalExtension>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>
</ext:UBLExtensions>
</xsl:if>

<ext:UBLExtensions>
<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:TaxSubtotalExtension</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:TaxSubtotalExtension>
<puf:TaxChargeability>
<cbc:TaxTypeCode>
<xsl:value-of select="''"/>
</cbc:TaxTypeCode>
</puf:TaxChargeability>
</puf:TaxSubtotalExtension>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>
</ext:UBLExtensions>


<cbc:TaxableAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_LINE_AMT, "0.00")'/>
</cbc:TaxableAmount>
<cbc:TaxAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_LINE_TAX_AMT, "0.00")'/>
</cbc:TaxAmount>
<cac:TaxCategory>
<cbc:ID>
<xsl:value-of select="TAX_CATEGORY_ID"/>
</cbc:ID>
<cbc:Name>
<xsl:value-of select="''"/>
</cbc:Name>
<cbc:Percent>
<xsl:value-of select="CS_TAX_RATE"/>
</cbc:Percent>
<xsl:if test="TAX_CATEGORY_ID != 'S'">
<cbc:TaxExemptionReasonCode>
<xsl:value-of select="''"/>
</cbc:TaxExemptionReasonCode>
<cbc:TaxExemptionReason>
<xsl:value-of select="TAX_EXEMPTION_REASON"/>
</cbc:TaxExemptionReason>
</xsl:if>

<cac:TaxScheme>
<cbc:ID>
<xsl:text>VAT</xsl:text>
</cbc:ID>
</cac:TaxScheme>
</cac:TaxCategory>
</cac:TaxSubtotal>
</cac:TaxTotal>
<cac:TaxTotal>
<cbc:TaxAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="TAX_CURR_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_LINE_TAX_AMT_LCY, "0.00")'/>
</cbc:TaxAmount>
</cac:TaxTotal>

<xsl:if test="TAX_CURR_CODE != INVOICE_CURRENCY_CODE">
<cac:TaxExchangeRate>
<cbc:SourceCurrencyCode>
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</cbc:SourceCurrencyCode>
<cbc:TargetCurrencyCode>
<xsl:value-of select="TAX_CURR_CODE"/>
</cbc:TargetCurrencyCode>
<cbc:CalculationRate>
<xsl:value-of select="EXCHANGE_RATE_SYSTEM"/>
</cbc:CalculationRate>
<cbc:MathematicOperatorCode>
<xsl:text>Multiply</xsl:text>
</cbc:MathematicOperatorCode>
</cac:TaxExchangeRate>
</xsl:if>


<cac:LegalMonetaryTotal>
<cbc:LineExtensionAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_LINE_AMT,"0.00")'/>
</cbc:LineExtensionAmount>
<cbc:TaxExclusiveAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_LINE_AMT,"0.00")'/>
</cbc:TaxExclusiveAmount>
<cbc:TaxInclusiveAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_TOTAL_AMOUNT,"0.00")'/>
</cbc:TaxInclusiveAmount>
<cbc:AllowanceTotalAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(0.00,"0.00")'/>
</cbc:AllowanceTotalAmount>
<cbc:ChargeTotalAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(0.00,"0.00")'/>
</cbc:ChargeTotalAmount>
<cbc:PrepaidAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(0.00,"0.00")'/>
</cbc:PrepaidAmount>
<cbc:PayableRoundingAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(0.00,"0.00")'/>
</cbc:PayableRoundingAmount>
<cbc:PayableAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select='format-number(CS_TOTAL_AMOUNT,"0.00")'/>
</cbc:PayableAmount>
</cac:LegalMonetaryTotal>

<xsl:for-each select="G_LINE">
<cac:InvoiceLine>

<ext:UBLExtensions>
<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:LineExtension</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:LineExtension>
<puf:RestrictedInformation>
<puf:key> universalUniqueLineNumber </puf:key>
<puf:value>Universal_unique_line_number</puf:value>
</puf:RestrictedInformation>
</puf:LineExtension>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>

<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:LineExtension</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:LineExtension>
<puf:RestrictedInformation>
<puf:key> originalLine </puf:key>
<puf:value> </puf:value>
</puf:RestrictedInformation>
</puf:LineExtension>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>
</ext:UBLExtensions>


<cbc:ID>
<xsl:value-of select="LINE_NUMBER"/>
</cbc:ID>
<cbc:InvoicedQuantity>
<xsl:attribute name="unitCode">
<xsl:value-of select="UNIT_OF_MEASURE"/>
</xsl:attribute>
<xsl:value-of select="QUANTITY_INVOICED"/>
</cbc:InvoicedQuantity>
<cbc:LineExtensionAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="../INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select="LINE_AMT"/>
</cbc:LineExtensionAmount>

<cac:TaxTotal>
<cac:TaxSubtotal>
<cac:TaxCategory>
<cbc:ID>
<xsl:value-of select="../TAX_CATEGORY_ID"/>
</cbc:ID>
<cbc:Percent>
<xsl:value-of select="TAX_RATE"/>
</cbc:Percent>
<cbc:Name>
<xsl:choose>
<xsl:when test="../TAX_CATEGORY_ID != 'S'">
<xsl:value-of select="../TAX_CATEGORY_ID"/>
</xsl:when>
<xsl:otherwise>
<xsl:value-of select="../TAX_SCHEME_NAME_STANDARD"/>
</xsl:otherwise>
</xsl:choose>
</cbc:Name>
</cac:TaxCategory>
</cac:TaxSubtotal>
</cac:TaxTotal>

<cac:Item>
<xsl:if test="ITEM_NAME != ''">
<cbc:Name>
<xsl:value-of select="ITEM_NAME"/>
</cbc:Name>
</xsl:if>
</cac:Item>

<cac:Price>
<cbc:PriceAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="../INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select="UNIT_SELL_PRICE"/>
</cbc:PriceAmount>
</cac:Price>

</cac:InvoiceLine>
</xsl:for-each>
</Invoice>
</xsl:if>


</xsl:for-each>
</xsl:template>
</xsl:stylesheet>