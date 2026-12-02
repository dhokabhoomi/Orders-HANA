namespace myapp;

entity Orders {
    key ID          : UUID;
        orderNumber : Integer; //populated via HANA Sequence
        customer    : String(100);
        amount      : Decimal(10, 2);
        status      : String(20);
        modifiedAt  : Timestamp; //Updated via HANA Trigger

}


entity OrderAuditLog {
    key logID    : UUID;
        orderID  : UUID;
        action   : String(50);
        loggedAt : Timestamp
}
