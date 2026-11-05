.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CEventDamage4FromERKS_:near
public _ZN12CEventDamageaSERKS_
.text segment byte public use32 'CODE'
_ZN12CEventDamageaSERKS_:
mov eax, dword ptr [esp + 4]
push esi
push eax
mov esi, ecx
call near ptr _ZN12CEventDamage4FromERKS_
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
