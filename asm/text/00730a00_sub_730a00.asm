.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c87c60:byte
extern unk_c87c7c:byte
extern unk_c87e58:byte
extern unk_c87fd4:byte
extern unk_c87fd8:byte
extern unk_c87fdc:byte
public sub_730a00
public loc_730a16
public loc_730a20
public loc_730a33
public loc_730a45
public loc_730a50
public loc_730a58
public loc_730a6b
public loc_730a90
public loc_730aa9
.text segment byte public use32 'CODE'
sub_730a00:
mov eax, dword ptr ds:[unk_c87c60]
push ebx
push ebp
xor ebp, ebp
push esi
xor ebx, ebx
cmp eax, ebp
push edi
jle short loc_730a45
mov esi, offset unk_c87c7c
loc_730a16:
mov eax, dword ptr [esi]
xor edi, edi
cmp eax, ebp
jle short loc_730a33
mov edi, edi
loc_730a20:
mov eax, dword ptr [esi + 4]
mov eax, dword ptr [eax + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi]
inc edi
cmp edi, eax
jl short loc_730a20
loc_730a33:
mov eax, dword ptr ds:[unk_c87c60]
mov dword ptr [esi], ebp
mov dword ptr [esi - 4], ebp
inc ebx
add esi, 01Ch
cmp ebx, eax
jl short loc_730a16
loc_730a45:
mov dword ptr ds:[unk_c87c60], ebp
mov esi, offset unk_c87e58
loc_730a50:
mov eax, dword ptr [esi]
xor edi, edi
cmp eax, ebp
jle short loc_730a6b
loc_730a58:
mov edx, dword ptr [esi + 4]
mov eax, dword ptr [edx + edi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr [esi]
inc edi
cmp edi, eax
jl short loc_730a58
loc_730a6b:
mov dword ptr [esi], ebp
mov dword ptr [esi - 4], ebp
add esi, 018h
cmp esi, offset unk_c87fd8
jl short loc_730a50
mov eax, dword ptr ds:[unk_c87fd8]
xor esi, esi
cmp eax, ebp
jle short loc_730aa9
jmp short loc_730a90
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_730a90:
mov edx, dword ptr ds:[unk_c87fdc]
mov eax, dword ptr [edx + esi*4]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 8]
mov eax, dword ptr ds:[unk_c87fd8]
inc esi
cmp esi, eax
jl short loc_730a90
loc_730aa9:
pop edi
pop esi
mov dword ptr ds:[unk_c87fd8], ebp
mov dword ptr ds:[unk_c87fd4], ebp
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
