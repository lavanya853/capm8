namespace Capm8.db;

Using { cuid,managed } from '@sap/cds/common';

entity Products:cuid{
   name     : String(50) @mandatory;
   description:String(100);
   discount :Integer @mandatory @assert.format : '^(?:[0-9]|[1-6][0-9]|70)$';
   price    : Decimal(9, 2) @mandatory;
   stock    : Integer @mandatory;
   image:LargeBinary @Core.MediaType:'image/jpeg'; 
}

entity Orders : cuid, managed {  
 customerName:String(20);
 customerMobile:String(10);
 storeName:String(15);
 netPrice:Decimal(8,2);
 items : Composition of many Orderitems on items.order=$self;
  
}

entity Orderitems : cuid {
   order: Association to Orders;
   product: Association to Products;
   quantity:Integer;
   unitPrice:Decimal(9,2);
   discount:Integer;
   totalPrice:Decimal(9,2);


}