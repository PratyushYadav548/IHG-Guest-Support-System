//Real-Time Business Requirement

//Whenever a Case is created with:

//Priority = High
//Origin = Email

//Automatically share the Case with the Escalation Manager with Edit access.

trigger CaseSharetoEslationMangerTrigger on Case (After insert) 
{
    if(trigger.isInsert && trigger.isAfter)
    {
        //Make it bulkified
        List<CaseShare> ShareCase = New List<CaseShare>();

        //Collect the Data 
        for(Case trcase : trigger.new)
        {
            //Check lookup fied empty or not
            if(trcase.Case_Share_to__c !=Null)
            {
                CaseShare csShare =  New CaseShare();

                csShare.CaseId = trcase.Id;
                csShare.UserOrGroupId = trcase.Case_Share_to__c; 
                csShare.RowCause = 'Manual';
                If(trcase.Priority == 'High'&& trcase.Origin == 'Phone')
                {
                   csShare.CaseAccessLevel = 'Edit'; 
                }
                else
                {
                     csShare.CaseAccessLevel = 'Read';
                }
                ShareCase.Add(csShare);


            }
        }
        if(!ShareCase.isEmpty())
        {
            Insert ShareCase;
        }
    }

}