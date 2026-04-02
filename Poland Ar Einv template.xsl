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
<cbc:Note>Textual note describing the reason for issuing a correction</cbc:Note>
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
<cbc:Name>
<xsl:choose>
<xsl:when test="TAX_CATEGORY_ID != 'S'">
<xsl:value-of select="TAX_CATEGORY_ID"/>
</xsl:when>
<xsl:otherwise>
<xsl:value-of select="TAX_SCHEME_NAME_STANDARD"/>
</xsl:otherwise>
</xsl:choose>
</cbc:Name>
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
<puf:value> </puf:value>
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


<xsl:if test="TRX_TYPE='CM'">
<CreditNote
xmlns="urn:pagero:PageroUniversalFormat:CreditNote:1.0"
xmlns:cac="urn:pagero:CommonAggregateComponents:1.0"
xmlns:cbc="urn:oasis:names:specification:ubl:schema:xsd:CommonBasicComponents-2"
xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance"
xmlns:xsd="http://www.w3.org/2001/XMLSchema"
xmlns:puf="urn:pagero:ExtensionComponent:1.0"
xmlns:ext="urn:oasis:names:specification:ubl:schema:xsd:CommonExtensionComponents-2">
<cbc:CustomizationID>urn:pagero.com:puf:billing:2.0</cbc:CustomizationID>
<cbc:ProfileID>urn:pagero.com:puf:billing:1.0</cbc:ProfileID>
<cbc:ID>
<xsl:value-of select="TRX_NUMBER"/>
</cbc:ID>
<cbc:IssueDate>
<xsl:value-of select="TRX_DATE"/>
</cbc:IssueDate>
<cbc:IssueTime>
<xsl:value-of select="TRX_DATE_TIME"/>
</cbc:IssueTime>
<cbc:CreditNoteTypeCode>
<xsl:value-of select="INV_TYPE_CODE"/>
</cbc:CreditNoteTypeCode>
<xsl:if test="TRX_COMMENTS != ''">
<cbc:Note>
<xsl:value-of select="TRX_COMMENTS"/>
</cbc:Note>
</xsl:if>
<cbc:DocumentCurrencyCode>
<xsl:value-of select="INVOICE_CURRENCY_CODE"/>
</cbc:DocumentCurrencyCode>
<xsl:if test="TAX_CURR_CODE != INVOICE_CURRENCY_CODE">
<cbc:TaxCurrencyCode>
<xsl:value-of select="TAX_CURR_CODE"/>
</cbc:TaxCurrencyCode>
</xsl:if>
<xsl:if test="BUYER_REFERENCE != ''">
<cbc:BuyerReference>
<xsl:value-of select="BUYER_REFERENCE"/>
</cbc:BuyerReference>
</xsl:if>
<xsl:if test="PURCHASE_ORDER != ''">
<cac:OrderReference>
<cbc:ID>
<xsl:value-of select="PURCHASE_ORDER"/>
</cbc:ID>
</cac:OrderReference>
</xsl:if>

<xsl:if test="ORIG_CUSTOMER_TRX_NUMBER != ''">
<cac:BillingReference>
<cac:InvoiceDocumentReference>
<ext:UBLExtensions>
<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:BillingReferenceExtension</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:BillingReferenceExtension>
<puf:ClearanceID>
<xsl:value-of select="ORIG_TRX_CLEARANCE_ID"/>
</puf:ClearanceID>
</puf:BillingReferenceExtension>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>
</ext:UBLExtensions>
<cbc:ID>
<xsl:value-of select="ORIG_CUSTOMER_TRX_NUMBER"/>
</cbc:ID>
<cbc:IssueDate>
<xsl:value-of select="ORIG_CUSTOMER_TRX_DATE"/>
</cbc:IssueDate>
</cac:InvoiceDocumentReference>
</cac:BillingReference>
</xsl:if>


<xsl:if test="CONTRACT_DOC_REF != ''">
<cac:ContractDocumentReference>
<cbc:ID>
<xsl:value-of select="CONTRACT_DOC_REF"/>
</cbc:ID>
</cac:ContractDocumentReference>
</xsl:if>
<cac:AccountingSupplierParty>
<cac:Party>
<cbc:IndustryClassificationCode>
<xsl:attribute name="name">
<xsl:value-of select="INDUSTRY_CLASSIF_CODE_ATTR"/>
</xsl:attribute>
<xsl:value-of select="INDUSTRY_CLASSIF_CODE"/>
</cbc:IndustryClassificationCode>
<xsl:if test="TIN_NUMBER != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:text>MY:TIN</xsl:text>
</xsl:attribute>
<xsl:value-of select="TIN_NUMBER"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>
<xsl:if test="BRN_NUMBER != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:value-of select="BRN_NUMBER_ATTR"/>
</xsl:attribute>
<xsl:value-of select="BRN_NUMBER"/>
</cbc:ID>
</cac:PartyIdentification>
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
<cbc:Name>
<xsl:value-of select="LE_COUNTRY_NAME"/>
</cbc:Name>
</cac:Country>
</cac:PostalAddress>
<xsl:if test="SST_REGISTRATION_NUMBER != ''">
<cac:PartyTaxScheme>
<cbc:CompanyID>
<xsl:value-of select="SST_REGISTRATION_NUMBER"/>
</cbc:CompanyID>
<cac:TaxScheme>
<cbc:ID>
<xsl:text>SST</xsl:text>
</cbc:ID>
</cac:TaxScheme>
</cac:PartyTaxScheme>
</xsl:if>
<cac:PartyLegalEntity>
<cbc:RegistrationName>
<xsl:value-of select="REGISTERED_NAME"/>
</cbc:RegistrationName>
</cac:PartyLegalEntity>
<xsl:if test="LE_TELEPHONE != '' or LE_ELECTRONIC_MAIL != ''">
<cac:Contact>
<xsl:if test="LE_TELEPHONE != ''">
<cbc:Telephone>
<xsl:value-of select="LE_TELEPHONE"/>
</cbc:Telephone>
</xsl:if>
<xsl:if test="LE_ELECTRONIC_MAIL != ''">
<cbc:ElectronicMail>
<xsl:value-of select="LE_ELECTRONIC_MAIL"/>
</cbc:ElectronicMail>
</xsl:if>
</cac:Contact>
</xsl:if>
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
<xsl:text>MY:TIN</xsl:text>
</xsl:attribute>
<xsl:value-of select="BILL_TIN_NUMBER"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>
<xsl:if test="BILL_BRN_NUMBER != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:value-of select="BILL_BRN_NUMBER_ATTR"/>
</xsl:attribute>
<xsl:value-of select="BILL_BRN_NUMBER"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>
<cac:PartyName>
<cbc:Name>
<xsl:value-of select="BILL_TO_ADDR1_ORIGINAL"/>
</cbc:Name>
</cac:PartyName>
<cac:PostalAddress>
<xsl:if test="BILL_TO_ADDR1 != ''">
<cbc:StreetName>
<xsl:value-of select="BILL_TO_ADDR1"/>
</cbc:StreetName>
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
<cbc:Name>
<xsl:value-of select="BILL_TO_COUNTRY_NAME"/>
</cbc:Name>
</cac:Country>
</cac:PostalAddress>
<xsl:if test="BILL_SST_REGISTRATION_NUMBER != ''">
<cac:PartyTaxScheme>
<cbc:CompanyID>
<xsl:value-of select="BILL_SST_REGISTRATION_NUMBER"/>
</cbc:CompanyID>
<cac:TaxScheme>
<cbc:ID>
<xsl:text>SST</xsl:text>
</cbc:ID>
</cac:TaxScheme>
</cac:PartyTaxScheme>
</xsl:if>
<cac:PartyLegalEntity>
<cbc:RegistrationName>
<xsl:value-of select="BILL_TO_ADDR1_ORIGINAL"/>
</cbc:RegistrationName>
</cac:PartyLegalEntity>
<xsl:if test="BILL_CUST_PHONE != '' or BILL_CUST_EMAIL != ''">
<cac:Contact>
<xsl:if test="BILL_CUST_PHONE != ''">
<cbc:Telephone>
<xsl:value-of select="BILL_CUST_PHONE"/>
</cbc:Telephone>
</xsl:if>
<xsl:if test="BILL_CUST_EMAIL != ''">
<cbc:ElectronicMail>
<xsl:value-of select="BILL_CUST_EMAIL"/>
</cbc:ElectronicMail>
</xsl:if>
</cac:Contact>
</xsl:if>
</cac:Party>
<cac:AccountingContact>
<xsl:if test="LE_ELECTRONIC_MAIL != ''">
<cbc:ElectronicMail>
<xsl:value-of select="LE_ELECTRONIC_MAIL"/>
</cbc:ElectronicMail>
</xsl:if>
</cac:AccountingContact>
</cac:AccountingCustomerParty>
<xsl:if test="SHIP_TO_CUST_NAME != ''">
<cac:Delivery>
<xsl:if test="ACTUAL_DEL_DATE != ''">
<cbc:ActualDeliveryDate>
<xsl:value-of select="ACTUAL_DEL_DATE"/>
</cbc:ActualDeliveryDate>
</xsl:if>
<xsl:if test="SHIP_TO_COUNTRY != ''">
<cac:DeliveryLocation>
<cac:Address>
<xsl:if test="SHIP_TO_ADDR1 != ''">
<cbc:StreetName>
<xsl:value-of select="SHIP_TO_ADDR1"/>
</cbc:StreetName>
</xsl:if>
<cbc:CityName>
<xsl:value-of select="SHIP_TO_CITY"/>
</cbc:CityName>
<xsl:if test="SHIP_TO_POSTCODE != ''">
<cbc:PostalZone>
<xsl:value-of select="SHIP_TO_POSTCODE"/>
</cbc:PostalZone>
</xsl:if>
<xsl:if test="SHIP_SUBENTITY_CODE != ''">
<cbc:CountrySubentityCode>
<xsl:value-of select="SHIP_SUBENTITY_CODE"/>
</cbc:CountrySubentityCode>
</xsl:if>
<cac:Country>
<cbc:IdentificationCode>
<xsl:value-of select="SHIP_TO_COUNTRY"/>
</cbc:IdentificationCode>
</cac:Country>
</cac:Address>
</cac:DeliveryLocation>
</xsl:if>
<cac:DeliveryParty>
<xsl:if test="SHIP_TIN_NUMBER != ''">
<cac:PartyIdentification>
<cbc:ID>
<xsl:attribute name="schemeID">
<xsl:text>MY:TIN</xsl:text>
</xsl:attribute>
<xsl:value-of select="SHIP_TIN_NUMBER"/>
</cbc:ID>
</cac:PartyIdentification>
</xsl:if>
<cac:PartyName>
<cbc:Name>
<xsl:value-of select="SHIP_TO_CUST_NAME"/>
</cbc:Name>
</cac:PartyName>
<xsl:if test="SHIP_SST_REGISTRATION_NUMBER != ''">
<cac:PartyTaxScheme>
<cbc:CompanyID>
<xsl:value-of select="SHIP_SST_REGISTRATION_NUMBER"/>
</cbc:CompanyID>
<cac:TaxScheme>
<cbc:ID>
<xsl:text>SST</xsl:text>
</cbc:ID>
</cac:TaxScheme>
</cac:PartyTaxScheme>
</xsl:if>
</cac:DeliveryParty>
</cac:Delivery>
</xsl:if>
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
<cbc:Percent>
<xsl:value-of select="CS_TAX_RATE"/>
</cbc:Percent>
<xsl:if test="TAX_CATEGORY_ID != 'S'">
<cbc:TaxExemptionReason>
<xsl:value-of select="TAX_EXEMPTION_REASON"/>
</cbc:TaxExemptionReason>
</xsl:if>
<cac:TaxScheme>
<cbc:ID>
<xsl:text>SST</xsl:text>
</cbc:ID>
<cbc:Name>
<xsl:choose>
<xsl:when test="TAX_CATEGORY_ID != 'S'">
<xsl:value-of select="TAX_CATEGORY_ID"/>
</xsl:when>
<xsl:otherwise>
<xsl:value-of select="TAX_SCHEME_NAME_STANDARD"/>
</xsl:otherwise>
</xsl:choose>
</cbc:Name>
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
<cac:CreditNoteLine>
<ext:UBLExtensions>
<ext:UBLExtension>
<ext:ExtensionURI>urn:pagero:ExtensionComponent:1.0:PageroExtension:LineExtension</ext:ExtensionURI>
<ext:ExtensionContent>
<puf:PageroExtension>
<puf:LineExtension>
<puf:LineExclAllowanceChargeAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="../INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select="LINE_AMT"/>
</puf:LineExclAllowanceChargeAmount>
</puf:LineExtension>
</puf:PageroExtension>
</ext:ExtensionContent>
</ext:UBLExtension>
</ext:UBLExtensions>
<cbc:ID>
<xsl:value-of select="LINE_NUMBER"/>
</cbc:ID>
<cbc:CreditedQuantity>
<xsl:attribute name="unitCode">
<xsl:value-of select="UNIT_OF_MEASURE"/>
</xsl:attribute>
<xsl:value-of select="QUANTITY_INVOICED"/>
</cbc:CreditedQuantity>
<cbc:LineExtensionAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="../INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select="LINE_AMT"/>
</cbc:LineExtensionAmount>
<cac:TaxTotal>
<cbc:TaxAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="../INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select="TAX_AMT"/>
</cbc:TaxAmount>
<cac:TaxSubtotal>
<cbc:TaxableAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="../INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select="LINE_AMT"/>
</cbc:TaxableAmount>
<cbc:TaxAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="../INVOICE_CURRENCY_CODE"/>
</xsl:attribute>
<xsl:value-of select="TAX_AMT"/>
</cbc:TaxAmount>
<cac:TaxCategory>
<cbc:ID>
<xsl:value-of select="../TAX_CATEGORY_ID"/>
</cbc:ID>
<cbc:Percent>
<xsl:value-of select="TAX_RATE"/>
</cbc:Percent>
<xsl:if test="../TAX_CATEGORY_ID != 'S'">
<cbc:TaxExemptionReason>
<xsl:value-of select="../TAX_EXEMPTION_REASON"/>
</cbc:TaxExemptionReason>
</xsl:if>
<cac:TaxScheme>
<cbc:ID>
<xsl:text>SST</xsl:text>
</cbc:ID>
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
</cac:TaxScheme>
</cac:TaxCategory>
</cac:TaxSubtotal>
</cac:TaxTotal>
<xsl:if test="../TAX_CURR_CODE != ../INVOICE_CURRENCY_CODE">
<cac:TaxTotal>
<cbc:TaxAmount>
<xsl:attribute name="currencyID">
<xsl:value-of select="../TAX_CURR_CODE"/>
</xsl:attribute>
<xsl:value-of select="TAX_AMT_LCY"/>
</cbc:TaxAmount>
</cac:TaxTotal>
</xsl:if>
<cac:Item>
<xsl:if test="LINE_DESCRIPTION != ''">
<cbc:Description>
<xsl:value-of select="LINE_DESCRIPTION"/>
</cbc:Description>
</xsl:if>
<xsl:if test="ITEM_NAME != ''">
<cbc:Name>
<xsl:value-of select="ITEM_NAME"/>
</cbc:Name>
</xsl:if>
<xsl:if test="COMMODITY_CLASSIF_CLASS != ''">
<cac:CommodityClassification>
<cbc:ItemClassificationCode>
<xsl:attribute name="listID">
<xsl:text>CLASS</xsl:text>
</xsl:attribute>
<xsl:value-of select="COMMODITY_CLASSIF_CLASS"/>
</cbc:ItemClassificationCode>
</cac:CommodityClassification>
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
</cac:CreditNoteLine>
</xsl:for-each>
</CreditNote>
</xsl:if>
</xsl:for-each>
</xsl:template>
</xsl:stylesheet>