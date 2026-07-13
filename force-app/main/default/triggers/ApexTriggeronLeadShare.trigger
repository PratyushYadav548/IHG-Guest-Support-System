trigger ApexTriggeronLeadShare on Lead (After insert) 
{
    //Step1
    if(Trigger.isInsert && Trigger.isAfter)
    {
        //Make it Bulkified
        List<Leadshare> ldShare = New List<Leadshare>();
        //Step3 Collect the Data
        for(Lead ldtriggershare : Trigger.new)
        {
            //Check Share Account Empty or not
            if(ldtriggershare.Sales_Manager__c != Null)
            {
                Leadshare ldshareak = new Leadshare();
        
                ldshareak.LeadId  = ldtriggershare.Id;
                ldshareak.UserOrGroupid = ldtriggershare.Sales_Manager__c;
                ldshareak.RowCause = 'Manual';
                if(ldtriggershare.LeadSource == 'Web' && ldtriggershare.Rating == 'Hot')
                {
                   ldshareak.LeadAccessLevel = 'Edit'; 
                }
                else if(ldtriggershare.LeadSource == 'Web' && ldtriggershare.Rating == 'Warm')
                {
                  ldshareak.LeadAccessLevel = 'Read';  
                }
                else if(ldtriggershare.LeadSource == 'Phone' && ldtriggershare.Rating == 'Hot')
                {
                  ldshareak.LeadAccessLevel = 'Read';  
                }
                else if(ldtriggershare.LeadSource == 'Event' && ldtriggershare.Rating == 'Hot')
                {
                  ldshareak.LeadAccessLevel = 'Edit';   
                }
                else
                {
                 ldshareak.LeadAccessLevel = 'Read';   
                }
                ldShare.Add(ldshareak);



            }
        }if(!ldShare.isEmpty())
        {
            Insert ldShare;
        }
    }

}