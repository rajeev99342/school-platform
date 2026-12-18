/// Returns [current] when it is an authorization response for
/// [redirectUri] (same origin and path, carrying `code`, `state` or
/// `error`), otherwise null.
Uri? webCallbackFrom(Uri current, Uri redirectUri) {
  if (current.scheme != redirectUri.scheme ||
      current.host != redirectUri.host ||
      current.port != redirectUri.port ||
      current.path != redirectUri.path) {
    return null;
  }
  final Map<String, String> query = current.queryParameters;
  final bool isResponse =
      query.containsKey('code') ||
      query.containsKey('state') ||
      query.containsKey('error');
  return isResponse ? current : null;
}

/// Takes the authorization response out of the address bar: when [current]
/// is a response for [redirectUri], replaces the URL with `/` through
/// [replaceUrl] (no navigation, history entry replaced) and returns it.
Uri? captureWebCallback(
  Uri current,
  Uri redirectUri,
  void Function(String path) replaceUrl,
) {
  final Uri? callback = webCallbackFrom(current, redirectUri);
  if (callback != null) {
    replaceUrl('/');
  }
  return callback;
}
