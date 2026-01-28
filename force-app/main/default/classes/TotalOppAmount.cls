public class TotalOppAmount {
    public static void calculate(List<OpportunityLineItem> oppLineItemList){
        system.debug('oppLineItemList =====>>> '+oppLineItemList);
        
        Set<Id> oppIds = new Set<Id>();
        for(OpportunityLineItem oli: oppLineItemList){
            if(oli.OpportunityId != null){
                oppIds.add(oli.OpportunityId);
            }
        }
        
        system.debug('oppIds ===>>>> '+oppIds);
        
        List<OpportunityLineItem> allOppItems = [select OpportunityId, TotalPrice from OpportunityLineItem where OpportunityId IN: oppIds];
        
        system.debug('allOppItems ===>>>> ' +allOppItems);
        
        Map<Id, Decimal> oppTotalSumMap = new Map<Id, Decimal>();
        
        Decimal sum = 0;
        
        for(OpportunityLineItem o: allOppItems){
            if(!oppTotalSumMap.containsKey(o.OpportunityId)){
                oppTotalSumMap.put(o.OpportunityId, sum);
            }
            sum = sum + o.TotalPrice;
            oppTotalSumMap.put(o.OpportunityId, sum);
        }
        
       // system.debug('oppTotalSumMap ===>>> ', +oppTotalSumMap);
        
        List<Opportunity> oppUpdate = new List<Opportunity>();
        for(Id i: oppTotalSumMap.keySet()){
            Opportunity opp = new Opportunity();
            opp.Id = i;
            opp.Total_Opportunity_Amount__c = oppTotalSumMap.get(i);
            oppUpdate.add(opp);
        }
        
        system.debug('oppUpdate ===>>>> '+oppUpdate);
        
        update oppUpdate;
    }
    
}