@isTest
private class SubscribersListLwcControllerTest {
    
    @TestSetup
    static void setupData() {
        List<Subscriber__c> subscribers = new List<Subscriber__c>();
        
        for (Integer i = 1; i <= 15; i++) {
            String status = Math.mod(i, 3) == 0 ? 'DISCONNECTED' : (Math.mod(i, 2) == 0 ? 'SUSPENDED' : 'ACTIVE');
            subscribers.add(new Subscriber__c(
                Name = 'Subscriber ' + i,
                Phone__c = '123456789' + i,
                Email__c = 'test' + i + '@test.com',
                Data_Used__c = i * 5,
                Country__c = 'USA',
                Date_Joined__c = Date.today().addDays(-i),
                Status__c = status
            ));
        }
        insert subscribers;
    }
    
    @isTest
    static void testGetSubscribersWithoutDisconnected() {
        Test.startTest();
        SubscribersData result = SubscribersListLwcController.getSubscribers('', false, 10, 1);
        Test.stopTest();
        
        System.assertNotEquals(null, result.records);
        for (Subscriber__c sub : result.records) {
            System.assertNotEquals('DISCONNECTED', sub.Status__c);
        }
    }
    
    @isTest
    static void testGetSubscribersWithDisconnected() {
        Test.startTest();
        SubscribersData result = SubscribersListLwcController.getSubscribers('', true, 10, 1);
        Test.stopTest();
        
        System.assertNotEquals(null, result.records);
        System.assertEquals(10, result.records.size());
        System.assertEquals(15, result.totalRecords);
        System.assertEquals(2, result.totalPages);
    }
    
    @isTest
    static void testSearchByName() {
        Test.startTest();
        SubscribersData result = SubscribersListLwcController.getSubscribers('Subscriber 1', true, 10, 1);
        Test.stopTest();
        
        System.assertNotEquals(null, result.records);
        for (Subscriber__c sub : result.records) {
            System.assert(sub.Name.contains('Subscriber 1'));
        }
    }
    
    @isTest
    static void testSearchByPhone() {
        Test.startTest();
        SubscribersData result = SubscribersListLwcController.getSubscribers('12345678910', true, 10, 1);
        Test.stopTest();
        
        System.assertNotEquals(null, result.records);
        System.assertEquals(1, result.records.size());
    }
    
    @isTest
    static void testPagination() {
        Test.startTest();
        SubscribersData page1 = SubscribersListLwcController.getSubscribers('', true, 10, 1);
        SubscribersData page2 = SubscribersListLwcController.getSubscribers('', true, 10, 2);
        Test.stopTest();
        
        System.assertEquals(10, page1.records.size());
        System.assertEquals(5, page2.records.size());
        System.assertNotEquals(page1.records[0].Id, page2.records[0].Id);
    }
    
    @isTest
    static void testNoResults() {
        Test.startTest();
        SubscribersData result = SubscribersListLwcController.getSubscribers('NonExistent', false, 10, 1);
        Test.stopTest();
        
        System.assertEquals(0, result.records.size());
        System.assertEquals(0, result.totalRecords);
    }
    
    @isTest
    static void testNullSearchTerm() {
        Test.startTest();
        SubscribersData result = SubscribersListLwcController.getSubscribers(null, false, 10, 1);
        Test.stopTest();
        
        System.assertNotEquals(null, result.records);
    }
}