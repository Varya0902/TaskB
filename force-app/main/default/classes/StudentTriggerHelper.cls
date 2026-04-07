public with sharing class StudentTriggerHelper {
    public static void calculateGrade(List<Student__c> students) {
        for (Student__c s : students) {
            if (s.Score__c >= 90) {
                s.Grade__c = 'A';
            } else if (s.Score__c >= 75) {
                s.Grade__c = 'B';
            } else {
                s.Grade__c = 'C';
            }
        }
    }
}