using OrderService as service from '../../srv/order-service';

annotate service.Orders with @(
    UI.HeaderInfo                : {
        TypeName      : 'Order',
        TypeNamePlural: 'Orders',
        Title         : {Value: orderNumber},
        Description   : {Value: customer}
    },
    UI.SelectionFields           : [
        customer,
        status
    ],
    UI.LineItem                  : [
        {
            $Type: 'UI.DataFieldWithUrl',
            Label: 'Order Summary',
            Value: 'View Order Summary',
            Url  : '/ordersummary/index.html',
        },
        {
            $Type: 'UI.DataField',
            Label: 'Order Number',
            Value: orderNumber,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Customer',
            Value: customer,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Amount',
            Value: amount,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Status',
            Value: status,
        },
        {
            $Type: 'UI.DataField',
            Label: 'Modified At',
            Value: modifiedAt,
        },
    ],
    UI.FieldGroup #GeneratedGroup: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Label: 'orderNumber',
                Value: orderNumber,
            },
            {
                $Type: 'UI.DataField',
                Label: 'customer',
                Value: customer,
            },
            {
                $Type: 'UI.DataField',
                Label: 'amount',
                Value: amount,
            },
            {
                $Type: 'UI.DataField',
                Label: 'status',
                Value: status,
            },
            {
                $Type: 'UI.DataField',
                Label: 'modifiedAt',
                Value: modifiedAt,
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
