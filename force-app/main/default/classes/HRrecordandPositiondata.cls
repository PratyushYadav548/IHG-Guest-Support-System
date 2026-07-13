public class HRrecordandPositiondata {

    public static void gethrpostiondata(String hrpositiondata) {

        if (String.isNotBlank(hrpositiondata)) {

            Hiring_Manager__c hrRecord = [

                SELECT Id,
                       Name,
                       Email_Address__c,
                       Contact_Number__c,
                       Currernt_CTC__c,
                       Designation__c,

                       (
                           SELECT Id,
                                  Name,
                                  Number_of_Vacancies__c,
                                  Location__c,
                                  Miestone_Date__c,
                                  HR_Email__c,
                                  HR_Contact_Nmuber__c,
                                  Postion_Status__c,
                                  Select_the_Country_name__c,
                                  Select_the_State_name__c
                           FROM TeslaPostions__r
                       )

                FROM Hiring_Manager__c
                WHERE Name = :hrpositiondata
                LIMIT 1

            ];

            if (hrRecord != null) {

                System.debug('================ HR DETAILS ================');
                System.debug('HR Manager Name : ' + hrRecord.Name);
                System.debug('Email Address   : ' + hrRecord.Email_Address__c);
                System.debug('Contact Number  : ' + hrRecord.Contact_Number__c);
                System.debug('Current CTC     : ' + hrRecord.Currernt_CTC__c);
                System.debug('Designation     : ' + hrRecord.Designation__c);

                if (!hrRecord.TeslaPostions__r.isEmpty()) {

                    System.debug('========== POSITION DETAILS ==========');

                    for (TeslaPostion__c tlsPosition : hrRecord.TeslaPostions__r) {

                        System.debug('--------------------------------------');
                        System.debug('Position Name      : ' + tlsPosition.Name);
                        System.debug('Vacancies          : ' + tlsPosition.Number_of_Vacancies__c);
                        System.debug('Location           : ' + tlsPosition.Location__c);
                        System.debug('Milestone Date     : ' + tlsPosition.Miestone_Date__c);
                        System.debug('HR Email           : ' + tlsPosition.HR_Email__c);
                        System.debug('HR Contact Number  : ' + tlsPosition.HR_Contact_Nmuber__c);
                        System.debug('Position Status    : ' + tlsPosition.Postion_Status__c);
                        System.debug('Country            : ' + tlsPosition.Select_the_Country_name__c);
                        System.debug('State              : ' + tlsPosition.Select_the_State_name__c);
                    }

                } else {

                    System.debug('No Position Records Found.');

                }

            }

        } else {

            System.debug('Please enter a valid Hiring Manager Name.');

        }

    }

}