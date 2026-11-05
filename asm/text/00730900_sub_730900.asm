.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
extern unk_8d6084:byte
extern unk_c87c60:byte
extern unk_c87c7c:byte
extern unk_c87e58:byte
extern unk_c87fd4:byte
extern unk_c87fd8:byte
extern unk_c87fdc:byte
public sub_730900
public loc_730916
public loc_730920
public loc_730933
public loc_73094b
public loc_730958
public loc_730963
public loc_730970
public loc_730983
public loc_73099b
public loc_7309b1
public loc_7309ca
public loc_7309ee
.text segment byte public use32 'CODE'
sub_730900:
mov eax, dword ptr ds:[unk_c87c60]
push ebx
push ebp
xor ebx, ebx
push esi
xor ebp, ebp
cmp eax, ebx
push edi
jle short loc_730958
mov esi, offset unk_c87c7c
loc_730916:
mov eax, dword ptr [esi]
xor edi, edi
cmp eax, ebx
jle short loc_730933
mov edi, edi
loc_730920:
mov eax, dword ptr [esi + 4]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi]
inc edi
cmp edi, eax
jl short loc_730920
loc_730933:
mov eax, dword ptr [esi + 4]
cmp eax, ebx
mov dword ptr [esi], ebx
mov dword ptr [esi - 4], ebx
je short loc_73094b
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 4], ebx
loc_73094b:
mov eax, dword ptr ds:[unk_c87c60]
inc ebp
add esi, 01Ch
cmp ebp, eax
jl short loc_730916
loc_730958:
mov dword ptr ds:[unk_c87c60], ebx
mov esi, offset unk_c87e58
loc_730963:
mov eax, dword ptr [esi]
xor edi, edi
cmp eax, ebx
jle short loc_730983
jmp short loc_730970
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_730970:
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [edx + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi]
inc edi
cmp edi, eax
jl short loc_730970
loc_730983:
mov eax, dword ptr [esi + 4]
cmp eax, ebx
mov dword ptr [esi], ebx
mov dword ptr [esi - 4], ebx
je short loc_73099b
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr [esi + 4], ebx
loc_73099b:
add esi, 018h
cmp esi, offset unk_c87fd8
jl short loc_730963
mov eax, dword ptr ds:[unk_c87fd8]
xor esi, esi
cmp eax, ebx
jle short loc_7309ca
loc_7309b1:
mov edx, dword ptr ds:[unk_c87fdc]
mov eax, dword ptr [edx + esi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr ds:[unk_c87fd8]
inc esi
cmp esi, eax
jl short loc_7309b1
loc_7309ca:
mov eax, dword ptr ds:[unk_c87fdc]
cmp eax, ebx
mov dword ptr ds:[unk_c87fd8], ebx
mov dword ptr ds:[unk_c87fd4], ebx
je short loc_7309ee
push eax
call near ptr _ZdlPv
add esp, 4
mov dword ptr ds:[unk_c87fdc], ebx
loc_7309ee:
pop edi
pop esi
pop ebp
mov byte ptr ds:[unk_8d6084], bl
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
