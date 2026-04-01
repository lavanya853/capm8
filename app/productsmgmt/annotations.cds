using ProductsMgmtService as service from '../../srv/products-srv';

annotate service.Products with @(
    UI.SelectionFields               : [
        ID,
        price,
        name,
        stock,
    ],
    UI.LineItem                      : [
        {
            $Type: 'UI.DataField',
            Value: ID,
        },
        {
            $Type: 'UI.DataField',
            Value: name,
        },
        {
            $Type: 'UI.DataField',
            Value: price,
        },
        {
            $Type: 'UI.DataField',
            Value: discount,

        },
        {
            $Type                    : 'UI.DataField',
            Value                    : status,
            Label                    : 'status',
            Criticality              : statuscriticality,
            CriticalityRepresentation: #WithIcon,
        },
        {
            $Type: 'UI.DataField',
            Value: stock,
        },
    ],
    UI.HeaderInfo                    : {
        TypeName      : 'Product',
        TypeNamePlural: 'Products',
        Title         : {
            $Type: 'UI.DataField',
            Value: name,
        },
        Description   : {
            $Type: 'UI.DataField',
            Value: description,
        },
        ImageUrl      : image,
    },
    UI.DataPoint #ID                 : {
        $Type: 'UI.DataPointType',
        Value: ID,
        Title: 'ID',
    },
    UI.DataPoint #price              : {
        $Type: 'UI.DataPointType',
        Value: price,
        Title: 'Price',
    },
    UI.DataPoint #stock              : {
        $Type: 'UI.DataPointType',
        Value: stock,
        Title: 'Stock',
    },
    UI.HeaderFacets                  : [
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'ID',
            Target: '@UI.DataPoint#ID',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'price',
            Target: '@UI.DataPoint#price',
        },
        {
            $Type : 'UI.ReferenceFacet',
            ID    : 'stock',
            Target: '@UI.DataPoint#stock',
        },
    ],
    UI.Facets                        : [
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Product Information',
            ID    : 'ProductInformation',
            Target: '@UI.FieldGroup#ProductInformation',
        },
        {
            $Type : 'UI.ReferenceFacet',
            Label : 'Upload Product Image',
            ID : 'UploadProductImage',
            Target : '@UI.FieldGroup#UploadProductImage1',
        },
    ],
    UI.FieldGroup #ProductInformation: {
        $Type: 'UI.FieldGroupType',
        Data : [
            {
                $Type: 'UI.DataField',
                Value: ID,
            },
            {
                $Type: 'UI.DataField',
                Value: name,
            },
            {
                $Type: 'UI.DataField',
                Value: description,
                Label: 'description',
            },
            {
                $Type: 'UI.DataField',
                Value: price,
            },
            {
                $Type: 'UI.DataField',
                Value: discount,
            },
            {
                $Type: 'UI.DataField',
                Value: stock,
            },
        ],
    },
    UI.FieldGroup #UploadProductImage: {
        $Type: 'UI.FieldGroupType',
        Data : [{
            $Type: 'UI.DataField',
            Value: image,
            Label: 'image',
        }, ],
    },
    UI.FieldGroup #uploadproductimage : {
        $Type : 'UI.FieldGroupType',
        Data : [
        ],
    },
    UI.FieldGroup #UploadProductImage1 : {
        $Type : 'UI.FieldGroupType',
        Data : [
            {
                $Type : 'UI.DataField',
                Value : 'image',
                Label : 'image',
            },
        ],
    },
);

annotate service.Products with {
    ID          @(
        Common.Label                   : 'Product ID',
        Common.ValueList               : {
            $Type         : 'Common.ValueListType',
            CollectionPath: 'Products',
            Parameters    : [
                {
                    $Type            : 'Common.ValueListParameterInOut',
                    LocalDataProperty: ID,
                    ValueListProperty: 'ID',
                },
                {
                    $Type            : 'Common.ValueListParameterDisplayOnly',
                    ValueListProperty: 'name',
                },
            ],
            Label         : 'Select Product ID',
        },
        Common.ValueListWithFixedValues: false,
    );
    price       @Common.Label: 'Price';
    name        @Common.Label: 'Name';
    stock       @Common.Label: 'Stock';
    discount    @Common.Label: 'Discount';
    description @Common.Label: 'Description'
    

};
