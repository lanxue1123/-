export class ImageAssets {
  static get(key?: string): Resource {
    if (key === 'friend') {
      return $r('app.media.friend');
    }
    if (key === 'lawyer') {
      return $r('app.media.lawyer');
    }
    if (key === 'shield') {
      return $r('app.media.shield');
    }
    return $r('app.media.cover');
  }
}
