trigger LeadAnnualRevanuefour on Lead (before insert,before update)
 {
    if(Trigger.isBefore && (Trigger.isInsert || Trigger.isUpdate))
    {
        for(Lead ldReocrd : Trigger.new)
        {
            if(ldReocrd.Title == Null || ldReocrd.Title == '')
            ldReocrd.Title.addError('Please Enter the Lead Title');

            else if(ldReocrd.Phone == Null || ldReocrd.Phone == '')
            ldReocrd.Phone.addError('Enter the Phone details');

            else if(ldReocrd.AnnualRevenue == Null )
            ldReocrd.AnnualRevenue.addError('Please Enter Valid Annual Revanue');

        }
    }

}