.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CMatrix8SetScaleEf:near
public _sub_54F050
.text segment byte public use32 'CODE'
_sub_54F050:
push esi
xor eax, eax
mov esi, ecx
mov dword ptr [esi + 040h], eax
mov dword ptr [esi + 044h], eax
mov eax, dword ptr [esp + 8]
push eax
call near ptr _ZN7CMatrix8SetScaleEf
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
