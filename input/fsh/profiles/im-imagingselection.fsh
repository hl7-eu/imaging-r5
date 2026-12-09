
Profile: ImagingSelectionEuImaging
Parent: ImagingSelection
Title: "ImagingSelection: General"
Description: "Patient-scoped selection of imaging data from a study."
* insert SetFmmAndStatusRule( 1, draft )
* subject only Reference( $EuPatient )

* derivedFrom 1..*
  * insert SliceElement( #profile, $this )
* derivedFrom contains study 1..1
* derivedFrom[study] only Reference( ImagingStudyEuImaging )

Profile: SrInstanceImagingSelectionEuImaging
Parent: ImagingSelectionEuImaging
Title: "ImagingSelection: DICOM SR Instance"
Description: "DICOM SR instance identified by its SOP Instance UID."
* insert SetFmmAndStatusRule( 1, draft )
* identifier 1..*
  * insert SliceElement( #value, type )
* identifier contains sopInstanceUid 1..1
* identifier[sopInstanceUid] only SopInstanceUidIdentifierEuImaging

* studyUid 1..1
* seriesUid 1..1
* instance 1..1
  * uid 1..1
  * subset 0..0
  * imageRegion2D 0..0
  * imageRegion3D 0..0
