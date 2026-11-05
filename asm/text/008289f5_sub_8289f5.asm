.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _has_osfxsr_set:near
extern unk_c9c400:byte
extern unk_c9c404:byte
public sub_8289f5
public loc_828a18
public loc_828a45
.text segment byte public use32 'CODE'
sub_8289f5:
push ebp
mov ebp, esp
sub esp, 4
push ebx
push edi
push esi
pushfd
pop eax
mov ecx, eax
xor eax, 0200000h
push eax
popfd
pushfd
pop edx
sub edx, ecx
je short loc_828a18
push ecx
popfd
mov eax, 1
cpuid
loc_828a18:
mov dword ptr [ebp - 4], edx
and dword ptr ds:[unk_c9c404], 0
and dword ptr ds:[unk_c9c400], 0
test byte ptr [ebp - 1], 4
je short loc_828a45
call near ptr _has_osfxsr_set
test eax, eax
je short loc_828a45
xor eax, eax
inc eax
mov dword ptr ds:[unk_c9c404], eax
mov dword ptr ds:[unk_c9c400], eax
loc_828a45:
xor eax, eax
pop esi
pop edi
pop ebx
leave
ret
.text ends
end
