sap.ui.define(['sap/fe/test/ListReport'], function(ListReport) {
    'use strict';

    var CustomPageDefinitions = {
        actions: {},
        assertions: {}
    };

    return new ListReport(
        {
            appId: 'com.demo.deudoresapp',
            componentId: 'DeudoresResumenList',
            contextPath: '/DeudoresResumen'
        },
        CustomPageDefinitions
    );
});