.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK14CDamageManager13GetDoorStatusE6eDoors:near
public _ZNK11CAutomobile13IsDoorMissingE6eDoors
.text segment byte public use32 'CODE'
_ZNK11CAutomobile13IsDoorMissingE6eDoors:
mov eax, dword ptr [esp + 4]
push eax
add ecx, 05A0h
call near ptr _ZNK14CDamageManager13GetDoorStatusE6eDoors
cmp al, 4
sete al
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
