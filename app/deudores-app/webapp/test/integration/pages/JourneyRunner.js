sap.ui.define([
    "sap/fe/test/JourneyRunner",
	"com/demo/deudoresapp/test/integration/pages/DeudoresResumenList",
	"com/demo/deudoresapp/test/integration/pages/DeudoresResumenObjectPage",
	"com/demo/deudoresapp/test/integration/pages/DeudoresMovObjectPage"
], function (JourneyRunner, DeudoresResumenList, DeudoresResumenObjectPage, DeudoresMovObjectPage) {
    'use strict';

    var runner = new JourneyRunner({
        launchUrl: sap.ui.require.toUrl('com/demo/deudoresapp') + '/test/flp.html#app-preview',
        pages: {
			onTheDeudoresResumenList: DeudoresResumenList,
			onTheDeudoresResumenObjectPage: DeudoresResumenObjectPage,
			onTheDeudoresMovObjectPage: DeudoresMovObjectPage
        },
        async: true
    });

    return runner;
});

