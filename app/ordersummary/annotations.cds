using OrderService as service from '../../srv/order-service';

annotate service.OrderSummary with @(
    UI.HeaderInfo                : {
        TypeName      : 'Order Summary',
        TypeNamePlural: 'Order Summaries',
        Title         : {Value: CUSTOMER},
        Description   : {Value: STATUS}
    },
    UI.SelectionFields           : [
        CUSTOMER,
        STATUS
    ],
    UI.LineItem                  : [
        {
            $Type: 'UI.DataFieldWithUrl',
            Label: 'Orders',
            Value: 'Manage Orders',
            Url  : '/orders/index.html',
        },
        {
            $Type: 'UI.DataField',
            Label: 'Customer',
            Value: CUSTOMER,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Status',
            Value: STATUS,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Total Amount',
            Value: TOTAL_AMOUNT,
        },
    ],
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'CUSTOMER',
                Value: CUSTOMER,
            },
            {
                $Type: 'UI.DataField',
                Label: 'STATUS',
                Value: STATUS,
            },
            {
                $Type: 'UI.DataField',
                Label: 'TOTAL_AMOUNT',
                Value: TOTAL_AMOUNT,
            },
        ],
    },
    UI.Facets                    : [{
        $Type : 'UI.ReferenceFacet',
        ID    : 'GeneratedFacet1',
        Label : 'General Information',
        Target: '@UI.FieldGroup#GeneratedGroup',
    }],
);
