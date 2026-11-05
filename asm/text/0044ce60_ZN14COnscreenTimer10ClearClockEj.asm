.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN14COnscreenTimer10ClearClockEj
public loc_44ce76
.text segment byte public use32 'CODE'
_ZN14COnscreenTimer10ClearClockEj:
mov eax, dword ptr [ecx]
cmp eax, dword ptr [esp + 4]
jne short loc_44ce76
xor eax, eax
mov dword ptr [ecx], eax
mov byte ptr [ecx + 4], al
mov byte ptr [ecx + 038h], al
mov byte ptr [ecx + 039h], 1
loc_44ce76:
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
