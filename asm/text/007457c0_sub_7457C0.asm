.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _sub_7457C0
public loc_7457df
public loc_7457e4
.text segment byte public use32 'CODE'
_sub_7457C0:
push ebp
mov ebp, esp
push ecx
push ebx
mov eax, 080000000h
cpuid
cmp eax, 080000000h
jbe short loc_7457df
mov eax, 080000001h
cpuid
mov dword ptr [ebp - 4], edx
jmp short loc_7457e4
loc_7457df:
xor eax, eax
mov dword ptr [ebp - 4], eax
loc_7457e4:
mov eax, dword ptr [ebp - 4]
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h
.text ends
end
