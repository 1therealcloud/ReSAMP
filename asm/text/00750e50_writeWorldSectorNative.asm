.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpWorldSectorNativeWrite:near
public _writeWorldSectorNative
.text segment byte public use32 'CODE'
_writeWorldSectorNative:
mov eax, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esp + 4]
push eax
push ecx
call near ptr __rpWorldSectorNativeWrite
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
