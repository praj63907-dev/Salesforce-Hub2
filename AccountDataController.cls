public with sharing class AccountDataController {
    @AuraEnabled(Cacheable = true)
 public Static List<Account> getAccountData(){
 try {
    List<Account> accList = [SELECT Id,Name,Phone,Rating,Email__c FROM Account LIMIT 1000];
    return accList;
 } catch(Exception ex){
    System.debug('Error:'+ ex.getMessage());
  throw new AuraHandledException('Error'+ ex.getMessage());  
 }

 }

 @AuraEnabled
 public static void updateAccountFields(List<Account> accList){
    if(accList == null || accList.isEmpty()){
        throw new AuraHandledException('No records Selected for update');
    }
      //CRUD  Check
    if(!Schema.SObjectType.Account.isUpdateable()){
    throw new AuraHandledException('You do not have permission to delete accounts.');
    }


    try {
        update accList;
    } catch (Exception e) {
        throw new AuraHandledException(e.getMessage());
    }
 }

  @AuraEnabled
 public static void deleteAccounts(List<Id> accountIds){
   if (accountIds == null || accountIds.isEmpty()) {
        throw new AuraHandledException('No records selected for deletion');
    }

    //CRUD  Check
   if (!Schema.SObjectType.Account.isDeletable()) {
    throw new AuraHandledException('You do not have permission to delete Account records.');
}


    try {
        List<Account> accDeleteList = [SELECT Id FROM Account WHERE Id IN: accountIds];
        delete accDeleteList;
    } catch (Exception e) {
        throw new AuraHandledException('Error while deleting accounts: ' + e.getMessage());
    }
 }

 @AuraEnabled
   public static void updateAccountData(List<Account> accList){
    System.debug('accList'+ accList);
    
    if(accList == null || accList.isEmpty()){
        throw new AuraHandledException('No Account Data For Update:');
    }
     // CRUD check
    if (!Schema.SObjectType.Account.isUpdateable()) {
        throw new AuraHandledException('You do not have permission to update Account records.');
    }
    List<Account> accountDataList = new List<Account>();
    try {
        for(account acc: accList){
            accountDataList.add(new Account(Id = acc.Id, Name = acc.Name, Phone = acc.Phone, Rating = acc.Rating));
        }
        
        update accountDataList;
    }
    catch(Exception ex){
    throw new  AuraHandledException('Error while Updating accounts:');
    }
   }

}