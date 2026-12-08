String authErrorMessage(String code) => switch (code) {
  'invalid-credential' ||
  'wrong-password' ||
  'user-not-found' => 'Incorrect email or password.',
  'invalid-email' => 'Please enter a valid email.',
  'email-already-in-use' => 'This email address is already registered.',
  'weak-password' => 'Please choose a stronger password.',
  'user-disabled' => 'This account has been disabled.',
  'too-many-requests' => 'Too many attempts. Please try again later.',
  'network-request-failed' => 'Check your connection and try again.',
  'operation-not-allowed' => 'Email and password sign-in is unavailable.',
  _ => 'Authentication failed. Please try again.',
};
