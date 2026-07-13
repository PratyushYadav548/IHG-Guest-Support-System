public class getCaseDetails {

    public static void GetAlltheSOQLData(String GetalldataRecord) {

        if(GetalldataRecord != null && GetalldataRecord != ''){

            Case csRecord = [
                SELECT Id,
                       CaseNumber,
                       Status,
                       Priority,
                       Origin,
                       Reason,
                       Subject,
                       Contact.FirstName,
                       Contact.LastName,
                       Contact.Email,
                       Contact.Account.Name,
                       Contact.Account.Rating,
                       Contact.Account.Industry,
                       Contact.Account.Owner.FirstName,
                       Contact.Account.Owner.LastName,
                       Contact.Account.Owner.Profile.Name,
                       Contact.Account.Owner.Profile.UserLicense.Name
                FROM Case
                WHERE CaseNumber = :GetalldataRecord
                LIMIT 1
            ];

            if(csRecord != null){

                System.debug('Case Record ID is ' + csRecord.Id);
                System.debug('Case Number is ' + csRecord.CaseNumber);
                System.debug('Case Record Status is ' + csRecord.Status);
                System.debug('Case Record Priority is ' + csRecord.Priority);
                System.debug('Case Record Subject is ' + csRecord.Subject);
                System.debug('Case Origin is ' + csRecord.Origin);

                if(csRecord.Contact != null){

                    System.debug('Contact Person Name is '
                        + csRecord.Contact.FirstName + ' '
                        + csRecord.Contact.LastName);

                    System.debug('Contact Email Address is '
                        + csRecord.Contact.Email);

                    if(csRecord.Contact.Account != null){

                        System.debug('Account Record Name is '
                            + csRecord.Contact.Account.Name);

                        System.debug('Account Industry is '
                            + csRecord.Contact.Account.Industry);

                        System.debug('Owner Name is '
                            + csRecord.Contact.Account.Owner.FirstName + ' '
                            + csRecord.Contact.Account.Owner.LastName);

                        System.debug('Owner Profile Name is '
                            + csRecord.Contact.Account.Owner.Profile.Name);

                        System.debug('User License is '
                            + csRecord.Contact.Account.Owner.Profile.UserLicense.Name);
                    }
                }
            }
        }
    }
}