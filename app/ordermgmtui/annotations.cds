using OrderMgmtService as service from '../../srv/ordermgmt-srv';

annotate service.Orders with @(
    UI.SelectionFields          : [
        netPrice,
        storeName,
        ID,
        customerName,
       
    ],
    UI.LineItem                 : [
        {
            $Type: 'UI.DataField',
            Value: ID,
        },
        {
            $Type: 'UI.DataField',
            Value: storeName,
        },
        {
            $Type: 'UI.DataField',
            Value: customerName,
        },
        {
            $Type: 'UI.DataField',
            Value: createdBy,
        },
        {
            $Type: 'UI.DataField',
            Value: netPrice,
        },
    ],
    UI.HeaderInfo               : {
        TypeName      : 'Order',
        TypeNamePlural: 'Orders',
        Title         : {
            $Type: 'UI.DataField',
            Value: ID,
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: netPrice,
        },
        TypeImageUrl  : 'sap-icon://activity-2',
    },
    UI.DataPoint #storeName     : {
        $Type: 'UI.DataPointType',
        Value: storeName,
        Title: 'storeName',
    },
    UI.DataPoint #customerName  : {
        $Type: 'UI.DataPointType',
        Value: customerName,
        Title: 'customerName',
    },
    UI.DataPoint #customerMobile: {
        $Type: 'UI.DataPointType',
        Value: customerMobile,
        Title: 'customerMobile',
    },
    UI.DataPoint #createdBy     : {
        $Type: 'UI.DataPointType',
        Value: createdBy,
        Title: 'createdBy',
    },
    UI.HeaderFacets             : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'Store Name',
            Target: '@UI.DataPoint#storeName',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'Customer Name',
            Target: '@UI.DataPoint#customerName',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'Customer Mobile',
            Target: '@UI.DataPoint#customerMobile',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'created By',
            Target: '@UI.DataPoint#createdBy',
        },
    ],
    UI.Facets : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Order Details',
            ID : 'OrderDetails1',
            Target : '@UI.FieldGroup#OrderDetails1',
        },
    ],
    UI.FieldGroup #OrderDetails : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : ID,
            },
            {
                $Type : 'UI.DataField',
                Value : customerName,
            },
            {
                $Type : 'UI.DataField',
                Value : customerMobile,
                
            },
            {
                $Type : 'UI.DataField',
                Value : storeName,
            },
            {
                $Type : 'UI.DataField',
                Value : netPrice,
            },
        ],
    },
    UI.DataPoint #storeName1 : {
        $Type : 'UI.DataPointType',
        Value : storeName,
        Title : 'StoreName',
    },
    UI.DataPoint #customerName1 : {
        $Type : 'UI.DataPointType',
        Value : customerName,
        Title : 'CustomerName',
    },
    UI.DataPoint #createdBy1 : {
        $Type : 'UI.DataPointType',
        Value : createdBy,
        Title : 'createdBy',
    },
    UI.DataPoint #customerName2 : {
        $Type : 'UI.DataPointType',
        Value : customerName,
        Title : 'customerName',
    },
    UI.DataPoint #storeName2 : {
        $Type : 'UI.DataPointType',
        Value : storeName,
        Title : 'storeName',
    },
    UI.DataPoint #createdBy2 : {
        $Type : 'UI.DataPointType',
        Value : createdBy,
        Title : 'createdBy',
    },
    UI.FieldGroup #OrderDetails1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
);

annotate service.Orders with {
    netPrice     @Common.Label: 'NetPrice';
    storeName    @Common.Label: 'StoreName';
    ID           @Common.Label: 'ID';
    customerName @Common.Label: 'Customer Name'

};



