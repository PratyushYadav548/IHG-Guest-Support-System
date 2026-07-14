@isTest
private class CaseAssignmentHandlerTest {

    @isTest
    static void testHighPriorityAssignment() {

        Group queue = [
            SELECT Id
            FROM Group
            WHERE Type='Queue'
            AND Name='VIP Support Queue'
            LIMIT 1
        ];

        Case c = new Case(
            Subject='VIP Test',
            Status='New',
            Priority='High'
        );

        insert c;

        Case result = [
            SELECT OwnerId
            FROM Case
            WHERE Id=:c.Id
        ];

        System.assertEquals(queue.Id, result.OwnerId);

    }

}