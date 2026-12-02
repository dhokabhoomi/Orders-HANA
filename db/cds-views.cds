@cds.persistence.exists
@cds.persistence.calcview
entity CV_ORDER_SUMMARY {
    key CUSTOMER     : String(100);
        STATUS       : String(20);
        TOTAL_AMOUNT : Decimal(15, 2);
}
