trigger StudentTrigger on Student__c (before insert, before update) {
    StudentTriggerHelper.calculateGrade(Trigger.new);
}