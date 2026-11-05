.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_86b81c:byte
extern unk_86b918:byte
public ?htest_one_block@D3DX@@YGXPAUjpeg_compress_struct@1@PAFHQAJ2@Z
public loc_5c4ba5
public loc_5c4bb0
public loc_5c4bd1
public loc_5c4be0
public loc_5c4bf1
public loc_5c4c14
public loc_5c4c1a
public loc_5c4c25
public loc_5c4c46
public loc_5c4c58
public loc_5c4c70
.text segment byte public use32 'CODE'
?htest_one_block@D3DX@@YGXPAUjpeg_compress_struct@1@PAFHQAJ2@Z:
push ebp
mov ebp, dword ptr [esp + 010h]
push edi
mov edi, eax
mov eax, dword ptr [esp + 010h]
movsx eax, word ptr [eax]
sub eax, ecx
jns short loc_5c4ba5
neg eax
loc_5c4ba5:
push ebx
push esi
xor esi, esi
test eax, eax
je short loc_5c4bd1
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c4bb0:
sar eax, 1
inc esi
test eax, eax
jne short loc_5c4bb0
cmp esi, 0Bh
jle short loc_5c4bd1
mov eax, dword ptr [esp + 014h]
mov ecx, dword ptr [eax]
mov dword ptr [ecx + 014h], 6
mov edx, dword ptr [eax]
push eax
call dword ptr [edx]
add esp, 4
loc_5c4bd1:
inc dword ptr [edi + esi*4]
xor edi, edi
mov ebx, offset unk_86b81c
jmp short loc_5c4be0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_5c4be0:
mov eax, dword ptr [ebx]
mov ecx, dword ptr [esp + 018h]
movsx eax, word ptr [ecx + eax*2]
test eax, eax
jne short loc_5c4bf1
inc edi
jmp short loc_5c4c58
loc_5c4bf1:
cmp edi, 0Fh
jle short loc_5c4c14
mov edx, dword ptr [ebp + 03C0h]
lea ecx, [edi - 010h]
shr ecx, 4
inc ecx
mov esi, ecx
neg esi
shl esi, 4
add edi, esi
add ecx, edx
mov dword ptr [ebp + 03C0h], ecx
loc_5c4c14:
test eax, eax
jge short loc_5c4c1a
neg eax
loc_5c4c1a:
sar eax, 1
test eax, eax
mov esi, 1
je short loc_5c4c46
loc_5c4c25:
sar eax, 1
inc esi
test eax, eax
jne short loc_5c4c25
cmp esi, 0Ah
jle short loc_5c4c46
mov eax, dword ptr [esp + 014h]
mov edx, dword ptr [eax]
mov dword ptr [edx + 014h], 6
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx]
add esp, 4
loc_5c4c46:
shl edi, 4
add edi, esi
mov ecx, dword ptr [ebp + edi*4]
lea eax, [ebp + edi*4]
inc ecx
mov dword ptr [eax], ecx
xor edi, edi
loc_5c4c58:
add ebx, 4
cmp ebx, offset unk_86b918
jl near ptr loc_5c4be0
test edi, edi
pop esi
pop ebx
jle short loc_5c4c70
inc dword ptr [ebp]
loc_5c4c70:
pop edi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
