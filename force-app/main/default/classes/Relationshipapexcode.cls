public Class Relationshipapexcode{
    Public static void GetallrecordsSoql (String accountRecordName)
    {
       //Check Record has empty or have some record
       If(accountRecordName != Null && accountRecordName != '')
       {
        List<Account> lstAccount = [Select Id,Name,Rating,Industry,AnnualRevenue,Phone,fax,Active__c,
        (Select Id,FirstName,LastName,Email,title,Phone from Contacts),
        (Select Id,CaseNumber,Status,Priority,Origin,Reason FROM Cases),
        (Select ID,Name,Amount,CloseDate,StageName,Probability FROM Opportunities) FROM Account WHERE Name =:accountRecordName];

        System.debug('Number of Matching Record Found'+ lstAccount.size() );

        //We Have to Store the Record 
        for(Account AccRecord :lstAccount)
        {
            System.debug('Account Name is '+ AccRecord.Name );
            System.debug('Account Rating  Value is '+ AccRecord.Rating);
            System.debug('IndustryNameis '+AccRecord.Industry);
            System.debug('Annual Revanue is '+AccRecord.AnnualRevenue);
            System.debug('Contact Number is '+AccRecord.Phone);
            System.debug('Fax Number is '+AccRecord.Fax);

            //Get Contact Records
            List <Contact>lstcontact = AccRecord.Contacts;
            System.debug('Number of related Contacts are'+lstcontact.size());
            for(Contact conRecord : lstcontact)
            {
                System.debug('Contact Record is '+conRecord);
            }
            //get case Reocrd
            List<Case> lstcase = AccRecord.Cases;
            System.debug('Number of related Case'+ lstcase.size() );
            for(Case csRecord :lstcase)
            {
                System.debug('Contact Record are'+csRecord);
            }
            List<Opportunity> lstopp = AccRecord.Opportunities;
            System.debug('number of opp are'+ lstopp.size());
            for(Opportunity oppRecord :lstopp)
            {
                System.debug('Case Record is'+oppRecord);
            }
        }
       }
       
    }

    }
