.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN7CMatrix16SetTranslateOnlyEfff
.text segment byte public use32 'CODE'
_ZN7CMatrix16SetTranslateOnlyEfff:
mov eax, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 030h], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [ecx + 034h], edx
mov dword ptr [ecx + 038h], eax
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
