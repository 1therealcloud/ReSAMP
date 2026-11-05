.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexScreamInCarThenLeave__m18
public loc_63c337
.text segment byte public use32 'CODE'
CTaskComplexScreamInCarThenLeave__m18:
cmp dword ptr [esp + 8], 2
jne short loc_63c337
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
mov dword ptr [esp + 8], 2
jmp dword ptr [eax + 018h]
loc_63c337:
xor al, al
ret 0Ch
db 090h,090h,090h,090h
.text ends
end
