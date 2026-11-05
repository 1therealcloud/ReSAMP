.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rpWorldSectorNativeRead:near
public _readWorldSectorNative
.text segment byte public use32 'CODE'
_readWorldSectorNative:
mov eax, dword ptr [esp + 0Ch]
push esi
mov esi, dword ptr [esp + 8]
push eax
push esi
call near ptr __rpWorldSectorNativeRead
add esp, 8
neg eax
sbb eax, eax
and eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
