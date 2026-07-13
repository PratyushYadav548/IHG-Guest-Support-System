trigger ActiveReocordPrevention on Account (before Delete) 
{
    if(trigger.isBefore && trigger.isDelete)
    {
        for(Account AccActive : trigger.old)
        {
            if(AccActive.Active__c ==  'Yes')
           AccActive.addError('You are not Authrized to Delte this Account It is on Actiove State'); 
        }
    }

}