.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern sub_822e2f:near
extern unk_887d5c:byte
public sub_4f4130
public loc_4f414b
.text segment byte public use32 'CODE'
sub_4f4130:
push esi
mov esi, ecx
mov dword ptr [esi], offset unk_887d5c
cmp dword ptr [esi + 024h], 010h
jb short loc_4f414b
mov eax, dword ptr [esi + 010h]
push eax
call near ptr _ZdlPv
add esp, 4
loc_4f414b:
xor eax, eax
mov dword ptr [esi + 024h], 0Fh
mov dword ptr [esi + 020h], eax
mov byte ptr [esi + 010h], al
mov ecx, esi
pop esi
jmp near ptr sub_822e2f
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
