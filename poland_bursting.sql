WITH fixed_values_lookup AS (
    SELECT
        flv.*
    FROM
        fnd_lookup_values_vl flv
    WHERE
            flv.lookup_type = 'AV_PL_EINV_FIXED_VAL'
        AND flv.enabled_flag = 'Y'
), hdr_data AS (
    SELECT
        rcta.customer_trx_id,
        rcta.trx_number,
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
        ) validation_status
    FROM
        ra_customer_trx_all rcta,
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
		fnd_lookup_values_vl      flv_inv_type ,
		ce_bank_accounts          cba ,
		ce_bank_branches_v        cbb,
		ra_customer_trx_all       rcta_prev,
        (
            SELECT
                TO_NUMBER(flvi.tag) threshold_days
            FROM
                fnd_lookup_values_vl flvi
            WHERE
                    flvi.lookup_type = 'AV_MY_EINV_FIXED_VAL'
                AND flvi.lookup_code = 'AR_THRESHOLD_DATE'
        )                        tbl_threshold_days
    WHERE
            1 = 1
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
    AND flv_inv_type.lookup_type = 'AV_PL_INV_TYPE_CODE'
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
		--AND rcta.trx_number = '3000022740'
)

SELECT
    hdr_data.customer_trx_id AS "KEY",
    'PL_EINV'                 template,
    'en-US'                  locale,
    'Text'                   output_format,
    'FTP'                    del_channel,
    (
        SELECT
            meaning
        FROM
            fnd_lookup_values_vl
        WHERE
                lookup_type = 'AV_COMMON_SFTP_BURSTING_DTLS'
            AND lookup_code = 'HOST'
    )                        parameter1,
    (
        SELECT
            meaning
        FROM
            fnd_lookup_values_vl
        WHERE
                lookup_type = 'AV_COMMON_SFTP_BURSTING_DTLS'
            AND lookup_code = 'USER_NAME'
    )                        parameter2,
    (
        SELECT
            meaning
        FROM
            fnd_lookup_values_vl
        WHERE
                lookup_type = 'AV_COMMON_SFTP_BURSTING_DTLS'
            AND lookup_code = 'PASSWORD'
    )                        parameter3,
    (
        SELECT
            meaning
        FROM
            fnd_lookup_values_vl
        WHERE
                lookup_type = 'AV_COMMON_SFTP_BURSTING_DTLS'
            AND lookup_code = 'SFTP_PATH_PL'
    )                        parameter4,
    'PL_'
    || trx_number
    || '_'
    || customer_trx_id
    || '_'
    || 'AR'
    || '.XML'                parameter5,
    'true'                   parameter6
FROM
    hdr_data
WHERE
    validation_status = 'Validated Successfully'
	
UNION ALL

SELECT
    hdr_data.customer_trx_id AS "KEY",
    'OutputError'            template,
    'en-US'                  locale,
    'HTML'                   output_format,
    'EMAIL'                  del_channel,
    (
        SELECT
            description
        FROM
            fnd_lookup_values_vl
        WHERE
                lookup_type = 'AV_MY_EINV_FIXED_VAL'
            AND lookup_code = 'VALIDATE_EMAIL_TO_AR'
    )                        parameter1,
    NULL                     parameter2,
    (
        SELECT
            description
        FROM
            fnd_lookup_values_vl
        WHERE
                lookup_type = 'AV_MY_EINV_FIXED_VAL'
            AND lookup_code = 'VALIDATE_EMAIL_FROM'
    )                        parameter3,
    CASE
        WHEN (
                SELECT
                    substr(external_virtual_host,
                           1,
                           instr(external_virtual_host, '.') - 1)
                FROM
                    fusion.ask_deployed_domains ad
                WHERE
                    ad.deployed_domain_name = 'FADomain'
            ) = 'elvf' THEN
                ''
        ELSE
            'Test- '
    END
    || 'Receivables E-Invoicing Pre-Validation Errors for '
    || trx_number            parameter4,
    ''                       parameter5,
    'false'                  parameter6
FROM
    hdr_data
WHERE
        validation_status = 'Has Validation Errors'
    AND EXISTS (
        SELECT
            1
        FROM
            fnd_lookup_values_vl flv
        WHERE
                flv.lookup_type = 'AV_MY_EINV_FIXED_VAL'
            AND flv.lookup_code = 'VALIDATE_EMAIL_FROM'
            AND flv.tag = 'Y'
    )