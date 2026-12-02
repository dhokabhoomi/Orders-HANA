sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"ordersummary/test/integration/pages/OrderSummaryList.gen",
	"ordersummary/test/integration/pages/OrderSummaryObjectPage.gen"
], function (JourneyRunner, OrderSummaryListGenerated, OrderSummaryObjectPageGenerated) {
    'use strict';

    const runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('ordersummary') + '/test/flp.html#app-preview',
        pages: {
			onTheOrderSummaryListGenerated: OrderSummaryListGenerated,
			onTheOrderSummaryObjectPageGenerated: OrderSummaryObjectPageGenerated
        },
        async: true
    });

    return runner;
});

