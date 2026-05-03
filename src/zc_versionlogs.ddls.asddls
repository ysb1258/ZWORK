@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZVERSIONLOGS'
}
@AccessControl.authorizationCheck: #MANDATORY
define  view entity ZC_VERSIONLOGS
 
  as projection on ZR_VERSIONLOGS
{
  key AutoincrementnumChild,
  Key Project,
  Key  Wbselement,
  Autoincrementnum,
  Srtucture,
  Boqheader,
  Headerdes,
  Itemdes,
  Qty,
  UOM,
  Unitprice,
  Amount,
  Remarks,
  Version,
  @Semantics: {
    user.createdBy: true
  }
  CreatedBy,
  @Semantics: {
    systemDateTime.createdAt: true
  }
  CreatedAt,
  @Semantics: {
    user.lastChangedBy: true
  }
  LastChangedBy,
  @Semantics: {
    systemDateTime.lastChangedAt: true
  }
  LastChangedAt,
  @Semantics: {
    systemDateTime.localInstanceLastChangedAt: true
  }
  LocalLastChangedAt,
  
  _ProjectDetails:redirected to parent ZC_PROJECTDETAILS
  
}
