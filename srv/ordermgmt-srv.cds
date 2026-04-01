
using {Capm8.db as db} from'../db/schema';

service OrderMgmtService {

      @odata.draft.enabled
      entity Orders as projection on db.Orders;
      entity OrderItems as projection on db.Orderitems;


      
}
