.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CDamageAtomicModelInfoD2Ev:near
extern _ZdlPv:near
public _ZN22CDamageAtomicModelInfoD0Ev
public loc_4c6248
.text segment byte public use32 'CODE'
_ZN22CDamageAtomicModelInfoD0Ev:
push esi
mov esi, ecx
call near ptr _ZN22CDamageAtomicModelInfoD2Ev
test byte ptr [esp + 8], 1
je short loc_4c6248
push esi
call near ptr _ZdlPv
add esp, 4
loc_4c6248:
mov eax, esi
pop esi
ret 4
db 090h,090h
.text ends
end
