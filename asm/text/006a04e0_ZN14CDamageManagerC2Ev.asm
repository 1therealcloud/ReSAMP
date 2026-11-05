.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CDamageManager17ResetDamageStatusEv:near
public _ZN14CDamageManagerC2Ev
.text segment byte public use32 'CODE'
_ZN14CDamageManagerC2Ev:
push esi
mov esi, ecx
call near ptr _ZN14CDamageManager17ResetDamageStatusEv
mov dword ptr [esi], 03F000000h
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
