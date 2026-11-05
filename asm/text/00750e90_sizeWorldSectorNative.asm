.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpWorldSectorNativeSize:near
public _sizeWorldSectorNative
.text segment byte public use32 'CODE'
_sizeWorldSectorNative:
mov eax, dword ptr [esp + 4]
push eax
call near ptr __rpWorldSectorNativeSize
add esp, 4
ret
db 090h,090h
.text ends
end
