.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_64F040
public loc_64f059
public loc_64f063
.text segment byte public use32 'CODE'
_sub_64F040:
mov ecx, dword ptr [esp + 8]
xor eax, eax
sub ecx, 0Ah
je short loc_64f059
dec ecx
jne short loc_64f063
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 0468h]
ret
loc_64f059:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 0460h]
loc_64f063:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
