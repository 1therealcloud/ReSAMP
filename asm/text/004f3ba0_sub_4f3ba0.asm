.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public sub_4f3ba0
public loc_4f3bb5
.text segment byte public use32 'CODE'
sub_4f3ba0:
push esi
mov esi, ecx
cmp dword ptr [esi + 018h], 010h
jb short loc_4f3bb5
mov eax, dword ptr [esi + 4]
push eax
call near ptr _ZdlPv
add esp, 4
loc_4f3bb5:
xor eax, eax
mov dword ptr [esi + 018h], 0Fh
mov dword ptr [esi + 014h], eax
mov byte ptr [esi + 4], al
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
