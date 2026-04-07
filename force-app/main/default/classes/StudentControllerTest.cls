@IsTest
private class StudentControllerTest {

    @TestSetup
    static void setup() {
        List<Student__c> students = new List<Student__c>();
        
        students.add(new Student__c(Name = 'Bad Student', Score__c = 10));
        students.add(new Student__c(Name = 'Excellent Student', Score__c = 100));
        students.add(new Student__c(Name = 'Good Student', Score__c = 80));
        
        insert students;
    }

    @IsTest
    static void testGetStudentsOrder() {

        List<Student__c> result = StudentController.getStudents();
        
        Assert.areEqual(3, result.size());
        
        Assert.areEqual(100, result[0].Score__c);
        Assert.areEqual(10, result[2].Score__c);
    }

    @IsTest
    static void testTopStudents() {
        List<Student__c> top = StudentController.getTopStudents(1);
        
        Assert.areEqual(1, top.size());
        Assert.areEqual(100, top[0].Score__c);
    }
} 