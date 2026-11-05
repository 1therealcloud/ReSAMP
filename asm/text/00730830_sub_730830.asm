.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Znwj:near
extern unk_8d6084:byte
extern unk_c87c60:byte
extern unk_c87c68:byte
extern unk_c87c6c:byte
extern unk_c87c70:byte
extern unk_c87c74:byte
extern unk_c87c78:byte
extern unk_c87c7c:byte
extern unk_c87c80:byte
extern unk_c87e5c:byte
extern unk_c87fc8:byte
extern unk_c87fcc:byte
extern unk_c87fd0:byte
extern unk_c87fd4:byte
extern unk_c87fd8:byte
extern unk_c87fdc:byte
public sub_730830
public loc_730890
.text segment byte public use32 'CODE'
sub_730830:
push ebx
push ebp
push esi
mov eax, 1
push edi
xor ebx, ebx
push 040h
mov dword ptr ds:[unk_c87c60], eax
mov byte ptr ds:[unk_8d6084], al
mov dword ptr ds:[unk_c87c68], ebx
mov dword ptr ds:[unk_c87c6c], ebx
mov dword ptr ds:[unk_c87c70], 0FFFFFFFFh
call near ptr _Znwj
mov ebp, 010h
add esp, 4
mov dword ptr ds:[unk_c87c80], eax
mov dword ptr ds:[unk_c87c74], ebp
mov dword ptr ds:[unk_c87c7c], ebx
mov dword ptr ds:[unk_c87c78], ebx
mov edi, 064h
mov esi, offset unk_c87e5c
jmp short loc_730890
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_730890:
push 040h
mov dword ptr [esi - 014h], 065h
mov dword ptr [esi - 010h], edi
call near ptr _Znwj
mov dword ptr [esi], eax
mov dword ptr [esi - 0Ch], ebp
mov dword ptr [esi - 4], ebx
mov dword ptr [esi - 8], ebx
add esi, 018h
add esp, 4
add edi, 064h
cmp esi, offset unk_c87fdc
jl short loc_730890
push 040h
mov dword ptr ds:[unk_c87fc8], 065h
mov dword ptr ds:[unk_c87fcc], ebx
call near ptr _Znwj
add esp, 4
pop edi
pop esi
mov dword ptr ds:[unk_c87fd0], ebp
pop ebp
mov dword ptr ds:[unk_c87fd8], ebx
mov dword ptr ds:[unk_c87fd4], ebx
mov dword ptr ds:[unk_c87fdc], eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
