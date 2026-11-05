.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern unk_bbc8c8:byte
public sub_5a56e0
public loc_5a5700
public loc_5a5718
public loc_5a5724
.text segment byte public use32 'CODE'
sub_5a56e0:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
shl edi, 7
xor esi, esi
add edi, offset unk_bbc8c8
jmp short loc_5a5700
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5a5700:
movsx eax, word ptr [edi]
cmp eax, -1
je short loc_5a5724
push eax
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
add esp, 8
cmp al, 0FFh
jne short loc_5a5718
xor al, al
loc_5a5718:
mov byte ptr [esi + ebx*1], al
inc esi
add edi, 2
cmp esi, 040h
jl short loc_5a5700
loc_5a5724:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
