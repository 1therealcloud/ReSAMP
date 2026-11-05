.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwResHeapInit
public loc_80ffff
.text segment byte public use32 'CODE'
__rwResHeapInit:
mov edx, dword ptr [esp + 4]
mov ecx, dword ptr [esp + 8]
add ecx, edx
lea eax, [edx + 027h]
and ecx, 0FFFFFFE0h
and al, 0E0h
sub ecx, eax
sub ecx, 020h
cmp ecx, 020h
jge short loc_80ffff
xor eax, eax
ret
loc_80ffff:
mov dword ptr [eax], edx
mov dword ptr [eax + 4], 0
mov dword ptr [eax + 8], 0
mov dword ptr [eax + 010h], 0
mov dword ptr [eax + 0Ch], ecx
mov dword ptr [edx], eax
mov dword ptr [edx + 4], eax
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
