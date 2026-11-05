.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?nodeD3D9WorldSectorAllInOneCSL@?1??RxNodeDefinitionGetD3D9WorldSectorAllInOne@@9@9:byte
public _RxNodeDefinitionGetD3D9WorldSectorAllInOne
.text segment byte public use32 'CODE'
_RxNodeDefinitionGetD3D9WorldSectorAllInOne:
mov eax, offset ?nodeD3D9WorldSectorAllInOneCSL@?1??RxNodeDefinitionGetD3D9WorldSectorAllInOne@@9@9
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
