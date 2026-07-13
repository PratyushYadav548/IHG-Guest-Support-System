trigger Accountvalidation on Account (before insert) 
{
    If(Trigger.isInsert && Trigger.isBefore)
    {
        For(Account AccRecord : Trigger.new)
        {
            if(AccRecord.Rating == Null || AccRecord.Rating == '')
            AccRecord.Rating.addError('Please Enter the Rating Value');
            
            Else if(AccRecord.Phone == Null || AccRecord.Phone =='')

            AccRecord.Phone.addError('Please Enter the Phone Number');

            Else if(AccRecord.Industry == Null || AccRecord.Industry == '')
            AccRecord.Industry.addError('Please Enter the Industry Value');

        }
    }

}