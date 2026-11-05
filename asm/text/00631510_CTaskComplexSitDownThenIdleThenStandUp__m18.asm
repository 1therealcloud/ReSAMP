.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public CTaskComplexSitDownThenIdleThenStandUp__m18
public loc_631527
.text segment byte public use32 'CODE'
CTaskComplexSitDownThenIdleThenStandUp__m18:
cmp dword ptr [esp + 8], 2
jne short loc_631527
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
mov dword ptr [esp + 8], 2
jmp dword ptr [eax + 018h]
loc_631527:
mov edx, dword ptr [esp + 0Ch]
push edx
mov edx, dword ptr [esp + 8]
mov dword ptr [ecx + 0Ch], 0
mov ecx, dword ptr [ecx + 8]
mov eax, dword ptr [ecx]
push 0
push edx
call dword ptr [eax + 018h]
xor al, al
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
