enum ErrorMessage {
  unknownError(
    10,
    'Unknown Error',
  ),
  invalidUserNameOrPassword(
    101,
    'Invalid UserName Or Password',
  ),
  userNotFound(
    102,
    'User Not Found',
  ),
  userLocked(
    103,
    'User Locked',
  ),
  invalidVerificationCode(
    201,
    'Invalid Verification Code',
  ),
  expiredRequest(
    202,
    'Expired Request',
  ),
  invalidRequest(
    203,
    'Invalid Request',
  ),
  requestNotFound(
    204,
    'Request Not Found',
  ),
  accountNumberAlreadyExists(
    205,
    'Account Number Already Exists',
  ),
  accountTitleAlreadyExists(
    206,
    'Account Title Already Exists',
  ),
  tFAlreadyConfigured(
    301,
    'TF Already Configured',
  ),
  tFAlreadyVerified(
    302,
    'TF Already Verified',
  ),
  oldPasswordMismatch(
    401,
    'Old Password Mismatch',
  ),
  emailNotFound(
    501,
    'Email Not Found',
  ),
  mobileNoNotFound(
    502,
    'Mobile No Not Found',
  ),
  associatedRecords(
    601,
    'Associated Records',
  ),
  recordAlreadyAssigned(
    602,
    'Record Already Assigned',
  ),
  recordAlreadyUnassigned(
    603,
    'Record Already Unassigned',
  ),
  recordNotFound(
    604,
    'Record Not Found',
  ),
  fileUploadError(
    701,
    'File Upload Error',
  ),
  firebaseError(
    800,
    'Firebase Error',
  );

  const ErrorMessage(
    this.value,
    this.text,
  );

  final int value;
  final String text;
}
