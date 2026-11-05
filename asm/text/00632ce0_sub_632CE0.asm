.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_632CE0
public loc_632cf3
.text segment byte public use32 'CODE'
_sub_632CE0:
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [eax]
mov ecx, dword ptr [ecx + edx*4 + 010h]
test ecx, ecx
jne short loc_632cf3
xor eax, eax
ret 0Ch
loc_632cf3:
mov eax, dword ptr [ecx]
call dword ptr [eax + 4]
ret 0Ch
db 090h,090h,090h,090h,090h
.text ends
end
