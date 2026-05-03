@AccessControl.authorizationCheck: #MANDATORY
@Metadata.allowExtensions: true
@ObjectModel.sapObjectNodeType.name: 'ZVERSIONLOGS'
@EndUserText.label: '###GENERATED Core Data Service Entity'
define  view entity ZR_VERSIONLOGS
  as select from zversionlogs
    association to parent ZR_PROJECTDETAILS as _ProjectDetails
  on $projection.Autoincrementnum = _ProjectDetails.Autoincrementnum
  and  $projection.Project = _ProjectDetails.Project
  and $projection.Wbselement = _ProjectDetails.Wbselement
{
  key autoincrementnum_child as AutoincrementnumChild,
  Key project as Project,
  Key  wbselement as Wbselement,
  autoincrementnum as Autoincrementnum,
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
  _ProjectDetails
}
