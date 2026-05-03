@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZPROJECTDETAILS'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define root view entity ZR_PROJECTDETAILS
  as select from zprojectdetails
  composition [0..*] of ZR_VERSIONLOGS as _Versionlogs
{
  key autoincrementnum as Autoincrementnum,
   key project as Project,
  key  wbselement as Wbselement,
  sno as sno,
  srtucture as Srtucture,
  boqheader as Boqheader,
  headerdes as Headerdes,
  itemdes as Itemdes,
  qty as Qty,
  uom as UOM,
  unitprice as Unitprice,
  amount as Amount,
  remarks as Remarks,
  version as Version,
  @Semantics.user.createdBy: true
  created_by as CreatedBy,
  @Semantics.systemDateTime.createdAt: true
  created_at as CreatedAt,
  @Semantics.user.lastChangedBy: true
  last_changed_by as LastChangedBy,
  @Semantics.systemDateTime.lastChangedAt: true
  last_changed_at as LastChangedAt,
  @Semantics.systemDateTime.localInstanceLastChangedAt: true
  local_last_changed_at as LocalLastChangedAt,
  _Versionlogs
}
