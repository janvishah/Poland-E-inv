/******************************************************************
 Date      		Developer     		Version  Description
 01-Oct-2024   	Jitendra Patel		1.0      New development for Malaysia AR Outbound - CR588
**********************************************************************/

SELECT
    rctla.customer_trx_id,
    CASE
        WHEN upper(rctla.attribute3) LIKE '%RENTAL%' THEN
            nvl(rctla.interface_line_attribute2, '')
        ELSE
            CAST(rctla.customer_trx_line_id AS VARCHAR(100))
    END                                                                                                                                                      group_ident,
    MIN(rctla.line_number)                                                                                                                                   line_number,
    MAX(nvl(uomv.unit_of_measure, 'EA'))                                                                                                                     unit_of_measure,
    round(MIN(nvl(rctla.quantity_invoiced, 1)), 2)                                                                                                           quantity_invoiced,
    to_char(round(SUM(nvl(rctla.extended_amount, 0)), 2), 'FM9999999990D90')                                                                                 line_amt,
    to_char(round(SUM(nvl(rctla_tax.extended_amount, 0)), 2), 'FM9999999990D90')                                                                             tax_amt,
    to_char(round((SUM(nvl(rctla.extended_amount, 0)) + SUM(nvl(rctla_tax.extended_amount, 0))), 2), 'FM9999999990D90')                                      total_amount,
    to_char(round(SUM((nvl(rctla.extended_amount, 0)) * :exchange_rate_system), 2), 'FM9999999990D90')                                                       line_amt_lcy,
    to_char(round(SUM((nvl(rctla_tax.extended_amount, 0)) * :exchange_rate_system), 2), 'FM9999999990D90')                                                   tax_amt_lcy,
    nvl(rctla_tax.tax_rate, 0)                                                                                                                               tax_rate,
    :tax_category_id                                                                                                                                         vat_vategory_code,
    :tax_scheme_name_standard                                                                                                                                tax_scheme_name,
    translate(translate(MAX(nvl(esiv.description, rctla.description)), CHR(13), ' '), CHR(10), ' ')                                                          line_description,
    translate(translate(MAX(nvl(esiv.item_number, nvl(esiv.description, rctla.description))), CHR(13), ' '), CHR(10), ' ')                                   item_name,
    CASE
        WHEN :commodity_class_dff IS NOT NULL THEN
            :commodity_class_dff
        WHEN :transaction_source_name = 'Manual' THEN
            '032'
        ELSE
            '022'
    END                                                                                                                                                      commodity_classif_class, --https://sdk.myinvois.hasil.gov.my/codes/classification-codes/
    to_char(round(SUM(nvl(rctla.unit_selling_price, 0)), 2), 'FM9999999990D90')                                                                              unit_sell_price
FROM
    ra_customer_trx_lines_all  rctla,
    ra_customer_trx_lines_all  rctla_tax,
    inv_units_of_measure_vl    uomv,
    egp_system_items_vl        esiv
WHERE
        rctla.line_type = 'LINE'
    AND rctla.customer_trx_line_id = rctla_tax.link_to_cust_trx_line_id (+)
    AND rctla_tax.line_type (+) = 'TAX'
    AND nvl(rctla_tax.extended_amount(+), 0) != 0
    AND rctla.uom_code = uomv.uom_code (+)
    AND rctla.inventory_item_id = esiv.inventory_item_id (+)
    AND rctla.customer_trx_id = :ori_customer_trx_id
GROUP BY
    rctla.customer_trx_id,
    rctla_tax.tax_rate,
    CASE
        WHEN upper(rctla.attribute3) LIKE '%RENTAL%' THEN
                nvl(rctla.interface_line_attribute2, '')
        ELSE
            CAST(rctla.customer_trx_line_id AS VARCHAR(100))
    END