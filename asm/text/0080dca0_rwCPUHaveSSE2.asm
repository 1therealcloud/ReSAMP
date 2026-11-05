.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwCPUHaveSSE2
public loc_80dcc6
public loc_80dcf0
.text segment byte public use32 'CODE'
__rwCPUHaveSSE2:
push ebp
mov ebp, esp
push ecx
xor ecx, ecx
push ebx
mov dword ptr [ebp - 4], ecx
push ebx
pushf
pop eax
mov ebx, eax
xor eax, 0200000h
push eax
popf
pushf
pop eax
xor eax, ebx
je short loc_80dcc6
mov dword ptr [ebp - 4], 1
loc_80dcc6:
push ebx
popf
pop ebx
cmp dword ptr [ebp - 4], ecx
je short loc_80dcf0
mov dword ptr [ebp - 4], ecx
mov eax, 1
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
mov dword ptr [ebp - 4], edx
mov eax, dword ptr [ebp - 4]
shr eax, 01Ah
and eax, 1
pop ebx
mov esp, ebp
pop ebp
ret
loc_80dcf0:
mov eax, ecx
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
