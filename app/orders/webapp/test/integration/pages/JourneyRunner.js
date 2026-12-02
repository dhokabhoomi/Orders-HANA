sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"orders/test/integration/pages/OrdersList.gen",
	"orders/test/integration/pages/OrdersObjectPage.gen"
], function (JourneyRunner, OrdersListGenerated, OrdersObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('orders') + '/test/flp.html#app-preview',
        pages: {
			onTheOrdersListGenerated: OrdersListGenerated,
			onTheOrdersObjectPageGenerated: OrdersObjectPageGenerated
        },
        async: true
    });

    return runner;
});

