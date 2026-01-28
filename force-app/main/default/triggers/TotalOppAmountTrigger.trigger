trigger TotalOppAmountTrigger on OpportunityLineItem (after insert, after update, after delete) {
	 if(Trigger.isDelete){
        TotalOppAmount.calculate(Trigger.old);
    } else {
        TotalOppAmount.calculate(Trigger.new);
    }
}