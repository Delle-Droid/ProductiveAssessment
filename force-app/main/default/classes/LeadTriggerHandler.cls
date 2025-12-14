public class LeadTriggerHandler {
    
    private static final String TARGET_VALUE = 'ej90';
    private static final String RECIPIENT_EMAIL = 'idan@productive.co.il';
    
    @TestVisible private static List<Messaging.SingleEmailMessage> lastEmailsSent;
    
    public static void sendEmails(List<Lead> newLeads, Map<Id, Lead> oldMap) {
        
        List<Messaging.SingleEmailMessage> emails = new List<Messaging.SingleEmailMessage>();
        
        for (Lead lead : newLeads) {
            Lead oldLead = oldMap.get(lead.Id);
            if (lead.Bot_Script__c == TARGET_VALUE && oldLead.Bot_Script__c != TARGET_VALUE) {
                emails.add(createEmail(lead));
            }
        }
        
        if (!emails.isEmpty()) {
            lastEmailsSent = emails;
            Messaging.sendEmail(emails);
        }
    }
    
    private static Messaging.SingleEmailMessage createEmail(Lead lead) {
        Messaging.SingleEmailMessage email = new Messaging.SingleEmailMessage();
        email.setToAddresses(new String[]{ RECIPIENT_EMAIL });
        email.setSubject('Lead record update: ' + lead.FirstName + ' ' + lead.LastName);
        email.setPlainTextBody(
            'First Name: ' + lead.FirstName + '\n' +
            'Last Name: ' + lead.LastName + '\n' +
            'Phone: ' + lead.Phone + '\n' +
            'Email: ' + lead.Email
        );
        return email;
    }
}