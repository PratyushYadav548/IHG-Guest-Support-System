trigger CaseAssignmentTrigger on Case (before insert, before update) {

    if (Trigger.isBefore) {
        CaseAssignmentHandler.assignHighPriorityCases(Trigger.new);
    }

}