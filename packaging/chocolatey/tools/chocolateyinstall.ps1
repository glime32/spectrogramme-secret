$ErrorActionPreference = 'Stop'
Install-ChocolateyZipPackage -PackageName 'spectrogramme-secret' `
  -Url64bit 'https://github.com/glime32/spectrogramme-secret/releases/download/v1.0.1/spectrogramme-secret-1.0.1-windows-x86_64.zip' `
  -Checksum64 '7a3084bacbcd9903fac8302d29e02abf52cd730be237a95b64d72fcb1f7caad8' -ChecksumType64 'sha256' `
  -UnzipLocation "$(Split-Path -Parent $MyInvocation.MyCommand.Definition)"
