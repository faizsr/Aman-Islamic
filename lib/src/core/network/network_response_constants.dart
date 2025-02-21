enum ResponseTypeStatus {
  success, // 200
  accCreated, // 201
  error, // 500
  notVerified,
  notAuthorized,
  notExist,
  invalidOtp,
  googleUserNotAuthorized,
  emailPassNotMatch,
  alreadyExist; // 409
}
