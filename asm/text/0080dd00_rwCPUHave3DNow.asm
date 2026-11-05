.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public __rwCPUHave3DNow
public loc_80dd27
public loc_80dd4e
public loc_80dd7a
.text segment byte public use32 'CODE'
__rwCPUHave3DNow:
push ebp
mov ebp, esp
push ecx
push ebx
push esi
xor esi, esi
mov dword ptr [ebp - 4], esi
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
je short loc_80dd27
mov dword ptr [ebp - 4], 1
loc_80dd27:
push ebx
popf
pop ebx
cmp dword ptr [ebp - 4], esi
je short loc_80dd7a
mov dword ptr [ebp - 4], esi
mov eax, 080000000h
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
cmp eax, 080000000h
jbe short loc_80dd4e
mov dword ptr [ebp - 4], 1
loc_80dd4e:
cmp dword ptr [ebp - 4], esi
je short loc_80dd7a
mov dword ptr [ebp - 4], esi
mov eax, 080000001h
xor ebx, ebx
xor ecx, ecx
xor edx, edx
cpuid
mov dword ptr [ebp - 4], edx
mov eax, dword ptr [ebp - 4]
and eax, 080000000h
neg eax
sbb eax, eax
neg eax
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
loc_80dd7a:
mov eax, esi
pop esi
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
