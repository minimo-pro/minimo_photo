# Settings

Persistent app settings live in `AppSettingsService`.

| Key | Default | Meaning |
|---|---:|---|
| `add_minimo_prefix` | `true` | Prefix output name with `minimo_` |
| `save_photos_to_album` | `false` | Save to the `Minimo` album |
| `prevent_screen_sleep` | `true` | Keep display awake during photo import and compression |
| `compression_quality` | `medium` | Last simple preset selected in the app |
| `keep_exif` | `true` | Keep supported EXIF fields in the compressed file |
| `save_beside_original` | `false` | Preselect Save beside original on iOS when gallery metadata is available |
| `remove_location` | `false` | Remove location from compressed output and saved Photos asset |
| `language_code` | system | UI locale override |
| `dark_theme` | system | Theme override |
| `stats_compressed_photos` | `0` | Successfully compressed photo count |
| `stats_saved_bytes` | `0` | Total bytes removed by compression |

New batches and shared imports restore the selected preset and EXIF setting.
An explicit Shortcuts preset overrides quality for that batch. Manual slider
changes stay in the current batch.

On iOS, the save sheet remembers taps on Save as new and Save beside original
when gallery metadata is available. Replace original always requires an
explicit choice and leaves the preference unchanged. Gallery metadata and
file EXIF are independent. Remove location takes precedence over both.

Picker copies use `picked_photos`; compressed outputs use `minimo_photo`.
Cache cleanup never touches gallery photos.
Compression statistics stay on-device in `shared_preferences`; skipped and
failed results are not counted.
