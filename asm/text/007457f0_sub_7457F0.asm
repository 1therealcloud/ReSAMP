.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aUnknownvendr_0:byte
extern unk_8d623c:byte
extern unk_8d6240:byte
public _sub_7457F0
public loc_745819
public loc_74581e
.text segment byte public use32 'CODE'
_sub_7457F0:
push ebp
mov ebp, esp
push ecx
push ebx
mov eax, 1
cpuid
mov dword ptr [ebp - 4], edx
mov eax, 080000000h
cpuid
cmp eax, 080000000h
jbe short loc_745819
mov eax, 080000001h
cpuid
mov dword ptr [ebp - 4], edx
jmp short loc_74581e
loc_745819:
xor eax, eax
mov dword ptr [ebp - 4], eax
loc_74581e:
xor eax, eax
cpuid
mov dword ptr ds:[aUnknownvendr_0], ebx
mov dword ptr ds:[unk_8d623c], edx
mov dword ptr ds:[unk_8d6240], ecx
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
