.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?nodeD3D9AtomicAllInOneCSL@?1??RxNodeDefinitionGetD3D9AtomicAllInOne@@9@9:byte
public _Z37RxNodeDefinitionGetD3D9AtomicAllInOnev
.text segment byte public use32 'CODE'
_Z37RxNodeDefinitionGetD3D9AtomicAllInOnev:
mov eax, offset ?nodeD3D9AtomicAllInOneCSL@?1??RxNodeDefinitionGetD3D9AtomicAllInOne@@9@9
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
