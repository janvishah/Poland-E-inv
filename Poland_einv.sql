/**********************************************************************
 Date      		Developer     		Version  Description
 24-Mar-2026   	Janvi Patel			1.0      New development for Poland Receivable E-invoice
**********************************************************************/

WITH fixed_values_lookup AS (
    SELECT
        flv.*
    FROM
        fnd_lookup_values_vl flv
    WHERE
            flv.lookup_type = 'AV_PL_EINV_FIXED_VALUE'
        AND flv.enabled_flag = 'Y'
)

select
	rcta.customer_trx_id                                                                          ori_customer_trx_id,
	rcta.trx_number,
	to_char(nvl(rcta.global_attribute_date5, rcta.trx_date), 'YYYY-MM-DD')                        trx_date,
    to_char(sysdate, 'HH24:MI:SS')                                                                trx_date_time,
	rctta.type                                                                                    trx_type,
	CASE
        WHEN rcta.global_attribute_date5 IS NULL THEN
            to_char(apsa.due_date, 'YYYY-MM-DD')
        ELSE
            to_char((nvl(rcta.global_attribute_date5, rcta.trx_date) +(apsa.due_date - rcta.trx_date)), 'YYYY-MM-DD')
    END                                                                                           due_date,
	translate(translate(rcta.comments, CHR(13), ' '), CHR(10), ' ')                               trx_comments,
	
	
	rcta.invoice_currency_code,
	round(nvl(rcta.exchange_rate, 1), 6)                                                          exchange_rate_system,
	
	---  <cac:AccountingSupplierParty> --------------
	(
        SELECT
            flv.meaning
        FROM
            fixed_values_lookup flv
        WHERE
            flv.lookup_code = 'GLN'
    )                                                                                             GLN_number,
	xep.name                                                                                      le_name,
	le_hl.address1                                                                                le_add1,
    le_hl.address2                                                                                le_add2,
    le_hl.city                                                                                    le_city,
    le_hl.postal_code                                                                             le_postcode,
	le_hl.country                                                                                 le_country_code,
	xr.registration_number																		  sst_registration_number,
	xr.registered_name,
		
	-------- <cac:AccountingCustomerParty> ----------
	bill_hca.account_number                                                                       bill_to_custno,
	CASE
        WHEN bill_hl.country = 'PL'
             AND bill_hcasa.attribute_category = 'Poland' THEN
            bill_hcasa.attribute1
        WHEN bill_hl.country <> 'PL'
             AND bill_hcasa.attribute_category = 'Poland'
             AND bill_hcasa.attribute1 IS NOT NULL THEN
            bill_hcasa.attribute1
        WHEN bill_hl.country <> 'PL' THEN
            'EI00000000020'
        ELSE
            ''
    END                       	bill_tin_number,    
	bill_hl.address1                                                                              bill_to_addr1_original,
	CASE
		WHEN bill_hca.customer_class_code IN ( 'Intercompany', 'Related Party', 'Outside Group' ) THEN
			bill_hl.address2
		ELSE
			bill_hl.address1
	END                                                                                           bill_to_addr1,
    bill_hl.address2                                                                              bill_to_addr2,
    bill_hl.city                                                                                  bill_to_city,
    bill_hl.postal_code                                                                           bill_to_postcode,
    flvv_bill_state.lookup_code			                                                          bill_subentity_code,
	bill_zx.registration_number                                                                   bill_sst_registration_number,
	
	--------<cac:AccountingContact>-----------------
	(
        SELECT
            flv.meaning
        FROM
            fixed_values_lookup flv
        WHERE
            flv.lookup_code = 'LE_Telephone'  ---- --_' || xep.legal_entity_identifier
    )                                                                                             le_telephone,
    (
        SELECT
            flv.meaning
        FROM
            fixed_values_lookup flv
        WHERE
            flv.lookup_code = 'LE_ElectronicMail'   --_' || xep.legal_entity_identifier
    )                                                                                             le_electronic_mail,
	
	--<cac:PaymentMeans>
    (
        SELECT
            flv.meaning
        FROM
            fixed_values_lookup flv
        WHERE
            flv.lookup_code = 'PAYMENYMEANS'
    )                            payment_means_code,
	cbb.eft_swift_code,
	
	cba.bank_account_num,
	
	--<cac:Delivery>
    to_char(nvl(rcta.global_attribute_date5, rcta.trx_date), 'YYYY-MM-DD')                        actual_del_date,
	
	--<cac:TaxTotal>
    CASE
        WHEN (
            SELECT
                SUM(nvl(rctla_tax.extended_amount, 0)) total_tax_amt
            FROM
                ra_customer_trx_lines_all  rctla,
                ra_customer_trx_lines_all  rctla_tax
            WHERE
                    rcta.customer_trx_id = rctla.customer_trx_id
                AND rctla.customer_trx_line_id = rctla_tax.link_to_cust_trx_line_id
                AND rctla.line_type = 'LINE'
                AND rctla_tax.line_type = 'TAX'
        ) <> 0 THEN
            'S'
        ELSE
            'E'
    END                                                                                           tax_category_id,
	flv_inv_type.meaning                                                                          inv_type_code,
	(
        SELECT
            flv.meaning
        FROM
            fixed_values_lookup flv
        WHERE
            flv.lookup_code = 'TAX_EXEM_REASON'
    )                                                                                             tax_exemption_reason,
	
	(select TRX_CURRENCY_CODE
	from zx_lines zl
	where zl.tax_registration_id = bill_zx.REGISTRATION_ID
		and rownum = 1) 																		  tax_currency_code,
	 /*(
        SELECT
            flv.meaning
        FROM
            fixed_values_lookup flv
            fixed_values_lookup flv
        WHERE
            flv.lookup_code = 'TaxSchemeName'
    )                                                                                             tax_scheme_name_standard,*/
	
	
	---- corrected invoice ----------
	rcta_prev.trx_number                                                                          orig_customer_trx_number,
    to_char(nvl(rcta_prev.global_attribute_date5, rcta_prev.trx_date), 'YYYY-MM-DD')              orig_customer_trx_date,
    CASE
        WHEN rcta_prev.trx_number IS NULL THEN
            NULL
        WHEN (
            SELECT
                to_date(fixed_lv.meaning, 'YYYY-MM-DD')
            FROM
                fixed_values_lookup fixed_lv
            WHERE
                fixed_lv.lookup_code = 'CUTOFF_DATE'
        ) > nvl(rcta_prev.global_attribute_date5, rcta_prev.trx_date)          THEN
            'NA'
        WHEN rcta_prev.global_attribute1 = 'PCD'            THEN
            rcta_prev.global_attribute9
        ELSE
            NULL
    END                                                                                           orig_trx_clearance_id,

(
            SELECT
                CASE
                    WHEN TRIM(replace((CASE
                        WHEN substr(all_validation, 1, 3) = '---' THEN
                            substr(all_validation,
                                   4,
                                   length(all_validation) - 3)
                        ELSE all_validation
                    END),
                                      '---',
                                      '')) IS NULL THEN
                        'Validated Successfully'
                    ELSE
                        'Has Validation Errors'
                END
            FROM
                (
                    SELECT
                            CASE
                                WHEN TO_NUMBER(trunc(sysdate) - trunc(rcta.trx_date)) > tbl_threshold_days.threshold_days THEN
                                        CASE
                                            WHEN rcta.global_attribute_date5 IS NULL THEN
                                                '---- The transaction date must be later than the '
                                                || ( trunc(sysdate) - tbl_threshold_days.threshold_days )
                                                || '. Or the delivery date (issue date) cannot be blank if the transaction date does not fall within the date range.'
                                            WHEN TO_NUMBER(trunc(sysdate) - trunc(rcta.global_attribute_date5)) > tbl_threshold_days.threshold_days
                                            THEN
                                                '---- The delivery date (issue date) must be later than the '
                                                || ( trunc(sysdate) - tbl_threshold_days.threshold_days )
                                                || '.'
                                            ELSE
                                                NULL
                                        END
                                ELSE
                                    NULL
                            END
                            ||
                            CASE
                                WHEN nvl(rcta.global_attribute_date5, sysdate) > sysdate THEN
                                    '---- The delivery date (issue date) should not be greater than current date.'
                                ELSE
                                    NULL
                            END
                            ||
                            CASE
                                WHEN rctta.type = 'CM'
                                     AND rcta.previous_customer_trx_id IS NULL THEN
                                    '---- This is a standalone credit memo and is not linked to the original transaction. The credit memo should be associated with the original invoice.'
                                ELSE
                                    NULL
                            END
                            ||
                            CASE
                                WHEN rcta.global_attribute1 IS NOT NULL THEN
                                    '---- The transaction has already been approved, and the UUID has been generated. Please check the LHDN portal and update the e-invoicing status to 40, in accordance with the defined process.'
                                ELSE
                                    NULL
                            END
                            ||
                            CASE
                                WHEN bill_hca.customer_class_code IN ( 'Intercompany', 'Related Party', 'Outside Group' )
                                     AND bill_hl.address2 IS NULL THEN
                                    '---- The street address (Address2) is missing for the customer#'
                                    || bill_hca.account_number
                                    || ' and site: '
                                    || bill_hps.party_site_number
                                    || '.'
                                ELSE
                                    NULL
                            END
                            ||
                            CASE
                                WHEN bill_hl.city IS NULL THEN
                                    '---- The city name is missing for the customer#'
                                    || bill_hca.account_number
                                    || ' and site: '
                                    || bill_hps.party_site_number
                                    || '.'
                                ELSE
                                    NULL
                            END
                            ||
                            CASE
                                WHEN bill_hl.postal_code IS NULL THEN
                                    '---- The postal code is missing for the customer#'
                                    || bill_hca.account_number
                                    || ' and site: '
                                    || bill_hps.party_site_number
                                    || '.'
                                ELSE
                                    NULL
                            END
                            ||                            
                            CASE
                                WHEN bill_hl.country IS NULL THEN
                                    '---- The country is missing for the customer#'
                                    || bill_hca.account_number
                                    || ' and site: '
                                    || bill_hps.party_site_number
                                    || '.'
                                ELSE
                                    NULL
                            END
                            ||                                                      
                            CASE
                                WHEN 1 > (
                                    SELECT
                                        COUNT(*)
                                    FROM
                                        ra_customer_trx_lines_all rctla,
                                        egp_system_items_vl       esiv
                                    WHERE
                                            rctla.line_type = 'LINE'
                                        AND rctla.customer_trx_id = rcta.customer_trx_id
                                        AND rctla.inventory_item_id = esiv.inventory_item_id (+)
                                        AND nvl(esiv.description, rctla.description) IS NULL
                                ) THEN
                                    NULL
                                ELSE
                                    '---- The description is missing for one of the transaction line.'
                            END
                        all_validation
                    FROM
                        dual
                )
        ) validation_errors
	
	
	
from ra_customer_trx_all rcta,
	ar_payment_schedules_all  apsa,
	xle_entity_profiles       xep,
	xle_registrations         xr,
	hz_locations              le_hl,
	hz_cust_site_uses_all     bill_hcsua,
    hz_cust_acct_sites_all    bill_hcasa,
    hz_cust_accounts          bill_hca,
	hz_party_sites            bill_hps,
    hz_locations              bill_hl,
	zx_registrations          bill_zx,
	zx_party_tax_profile      bill_zptp,   
	fun_all_business_units_v  fabuv,
	fnd_lookup_values_vl      flvv_bill_state,
	ra_cust_trx_types_all     rctta,
	fixed_values_lookup        flv_inv_type ,	     
	ce_bank_accounts          cba ,
	ce_bank_branches_v        cbb,
	ra_customer_trx_all       rcta_prev,
	 (
        SELECT
            to_number(flvi.tag) threshold_days
        FROM
            fnd_lookup_values_vl flvi
        WHERE
                flvi.lookup_type = 'AV_PL_EINV_FIXED_VAL'
            AND flvi.lookup_code = 'AR_THRESHOLD_DATE'
    )                         tbl_threshold_days
	
where 1 = 1
	and rcta.trx_number in ('480108000231','480109000076','480108000557')
	 AND rcta.customer_trx_id = apsa.customer_trx_id
	AND rcta.legal_entity_id = xep.legal_entity_id
	AND xep.legal_entity_id = xr.source_id
    AND xr.source_table = 'XLE_ENTITY_PROFILES'
    AND xr.identifying_flag = 'Y'
    AND sysdate BETWEEN nvl(xr.effective_from, sysdate) AND nvl(xr.effective_to, sysdate)
    AND xr.location_id = le_hl.location_id
	AND rcta.bill_to_site_use_id = bill_hcsua.site_use_id
    AND bill_hcsua.cust_acct_site_id = bill_hcasa.cust_acct_site_id
    AND bill_hcasa.cust_account_id = bill_hca.cust_account_id
	AND bill_hcasa.party_site_id = bill_hps.party_site_id
    AND bill_hps.location_id = bill_hl.location_id
	AND bill_hps.party_site_id = bill_zptp.party_id (+)
    AND bill_zptp.party_type_code (+) = 'THIRD_PARTY_SITE'
    AND bill_zptp.party_tax_profile_id = bill_zx.party_tax_profile_id (+)
    AND sysdate BETWEEN bill_zx.effective_from (+) AND nvl(bill_zx.effective_to(+), sysdate)
	AND bill_zx.registration_type_code(+) = 'VAT' 
	AND rcta.org_id = fabuv.bu_id
	AND fabuv.bu_name = 'PL BU'
	AND upper(bill_hl.state) = upper(flvv_bill_state.meaning(+))
    AND flvv_bill_state.lookup_type (+) = 'AV_PL_EINV_STATE_CODE'
    AND flvv_bill_state.enabled_flag (+) = 'Y'
	AND rcta.cust_trx_type_seq_id = rctta.cust_trx_type_seq_id
	AND decode(rctta.type, 'INV', 'Invoice', 'CM', 'Credit memo',
               'DM', 'Debit memo', rctta.type) = flv_inv_type.lookup_code   
	AND rcta.legal_entity_id = cba.account_owner_org_id (+)
     AND CASE
            WHEN rcta.invoice_currency_code NOT IN ( 'PLN', 'USD' ) THEN
                'USD'
            ELSE
                rcta.invoice_currency_code
        END = cba.currency_code (+)
    AND cba.ar_use_allowed_flag (+) = 'Y'
    AND cba.end_date (+) IS NULL
    AND cba.account_holder_name_alt (+) = 'AR INV PRINT'
	AND cba.bank_branch_id = cbb.branch_party_id (+)
	AND rcta.previous_customer_trx_id = rcta_prev.customer_trx_id (+)
	--AND rcta.complete_flag = 'Y'
   -- AND rcta.attribute12 = '1'
    /*AND nvl(rcta.global_attribute_date5, rcta.trx_date) >= (
        SELECT
            to_date(fixed_lv.meaning, 'YYYY-MM-DD')
        FROM
            fixed_values_lookup fixed_lv
        WHERE
            fixed_lv.lookup_code = 'CUTOFF_DATE'
    )*/