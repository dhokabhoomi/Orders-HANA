using {myapp as db} from '../db/schema';
using {CV_ORDER_SUMMARY} from '../db/cds-views';

service OrderService {
    @odata.draft.enabled
    entity Orders        as
        projection on db.Orders {
            *,
            @readonly orderNumber,
            @readonly modifiedAt
        };

    @readonly
    entity OrderSummary  as projection on CV_ORDER_SUMMARY;

    @readonly
    entity OrderAuditLog as projection on db.OrderAuditLog;
}
