trigger TransferAccountTrigger on Account (before insert) 
{
    If(Trigger.isInsert && Trigger.isBefore)
    {
        //get the Development User Record id 
        User Userinfo = [Select Id,FirstName,LastName,IsActive FROM User WHERE 
        Username =:System.Label.AccountjulyValidation];
        {
            for(Account accRecord :Trigger.new)
            {
                if(accRecord.Rating =='Hot'&& accRecord.Industry== 'Communications'&& accRecord.AnnualRevenue == 6000000 && accRecord.Active__c =='Yes' && Userinfo.id != Null )
                 {
                    accRecord.OwnerId =Userinfo.Id;
                 }
            }


        }
    }

}