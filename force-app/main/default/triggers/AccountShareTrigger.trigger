trigger AccountShareTrigger on Account (After insert) 
{
    if(trigger.isInsert && trigger.isAfter)
    {
        //Make bulkified
        List<AccountShare> shareAccount = new List<AccountShare>();
        //Collect the Data
        for(Account accRecord : Trigger.new)
        {
            //Check Share Record in lwc  is Emplty or not

            if(accRecord.Shared_Record_To__c != Null)
            {
                AccountShare accshare = new AccountShare();

                accshare.AccountId = accRecord.Id;
                accshare.UserOrGroupid = accRecord.Shared_Record_To__c;
                accshare.RowCause = 'Manual';
                if(accRecord.AnnualRevenue > 5000000)
                {
                  accshare.AccountAccessLevel = 'Edit';
                  

                }
                else
                {
                  accshare.AccountAccessLevel = 'Read';
                  
                }
                accshare.opportunityAccessLevel = 'Read';
                accshare.CaseAccessLevel ='Read';

                shareAccount.Add(accshare);
                


            }
        }if(!shareAccount.isEmpty())
        {
            Insert shareAccount;
        }
        
    }
}