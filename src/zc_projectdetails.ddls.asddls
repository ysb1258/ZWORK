@Metadata.allowExtensions: true
@Metadata.ignorePropagatedAnnotations: true
@EndUserText: {
  label: '###GENERATED Core Data Service Entity'
}
@ObjectModel: {
  sapObjectNodeType.name: 'ZPROJECTDETAILS'
}
@AccessControl.authorizationCheck: #MANDATORY
define root view entity ZC_PROJECTDETAILS
  provider contract transactional_query
  as projection on ZR_PROJECTDETAILS
{
  key Autoincrementnum,
  key Project,
   key Wbselement,
   sno,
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
  _Versionlogs : redirected to composition child ZC_VERSIONLOGS
}
