public with sharing class CaseAssignmentHandler {

    public static void assignHighPriorityCases(List<Case> caseList) {

        List<Group> queueList = [
            SELECT Id
            FROM Group
            WHERE Type = 'Queue'
            AND Name = 'VIP Support Queue'
            LIMIT 1
        ];

        if(queueList.isEmpty()){
            return;
        }

        Id queueId = queueList[0].Id;

        for(Case cs : caseList){

            if(cs.Priority == 'High'){
                cs.OwnerId = queueId;
            }

        }
    }
}