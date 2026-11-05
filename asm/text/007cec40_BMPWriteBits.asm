.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwStreamWriteP8RwStreamPKvj:near
public _BMPWriteBits?
public loc_7cec6b
public loc_7cec88
public loc_7cec8f
public loc_7cecc1
public loc_7cece5
public loc_7ced03
public loc_7ced09
public loc_7ced1d
public loc_7ced38
.text segment byte public use32 'CODE'
_BMPWriteBits?:
mov eax, dword ptr [esp + 010h]
push ebx
push ebp
push esi
cmp eax, 4
push edi
jne short loc_7cec8f
mov esi, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 024h]
xor eax, eax
mov ecx, dword ptr [esi + 010h]
mov edi, dword ptr [esi + 014h]
imul ecx, dword ptr [esp + 01Ch]
mov edx, dword ptr [esi + 4]
add ecx, edi
test edx, edx
jle short loc_7cec88
loc_7cec6b:
mov dl, byte ptr [ecx + eax*1]
mov bl, byte ptr [ecx + eax*1 + 1]
mov edi, eax
add eax, 2
shl dl, 4
sar edi, 1
or dl, bl
mov byte ptr [edi + ebp*1], dl
mov edx, dword ptr [esi + 4]
cmp eax, edx
jl short loc_7cec6b
loc_7cec88:
mov ebx, dword ptr [esi + 4]
sar ebx, 1
jmp short loc_7ced09
loc_7cec8f:
cmp eax, 8
jne short loc_7cecc1
mov eax, dword ptr [esp + 018h]
mov esi, dword ptr [eax + 010h]
mov ebp, dword ptr [eax + 014h]
imul esi, dword ptr [esp + 01Ch]
mov ecx, dword ptr [eax + 4]
add esi, ebp
mov ebp, dword ptr [esp + 024h]
mov edx, ecx
mov edi, ebp
shr ecx, 2
rep movsd
mov ecx, edx
and ecx, 3
rep movsb
mov ebx, dword ptr [eax + 4]
jmp short loc_7ced09
loc_7cecc1:
mov esi, dword ptr [esp + 018h]
mov ebp, dword ptr [esp + 024h]
xor edi, edi
mov eax, dword ptr [esi + 010h]
mov edx, dword ptr [esi + 014h]
imul eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr [esi + 4]
add eax, edx
test ecx, ecx
jle short loc_7ced03
add eax, 2
lea ecx, [ebp + 1]
loc_7cece5:
mov dl, byte ptr [eax - 2]
inc edi
mov byte ptr [ecx + 1], dl
mov dl, byte ptr [eax - 1]
mov byte ptr [ecx], dl
mov dl, byte ptr [eax]
mov byte ptr [ecx - 1], dl
mov edx, dword ptr [esi + 4]
add eax, 4
add ecx, 3
cmp edi, edx
jl short loc_7cece5
loc_7ced03:
mov esi, dword ptr [esi + 4]
lea ebx, [esi + esi*2]
loc_7ced09:
mov esi, dword ptr [esp + 014h]
push ebx
push ebp
push esi
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
test bl, 3
je short loc_7ced38
loc_7ced1d:
lea eax, [esp + 018h]
push 1
push eax
push esi
mov byte ptr [esp + 024h], 0
call near ptr _Z13RwStreamWriteP8RwStreamPKvj
add esp, 0Ch
inc ebx
test bl, 3
jne short loc_7ced1d
loc_7ced38:
pop edi
pop esi
mov eax, ebx
pop ebp
pop ebx
ret
db 090h
.text ends
end
