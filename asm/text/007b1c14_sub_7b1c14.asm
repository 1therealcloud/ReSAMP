.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fMinusOne:byte
extern sub_7aeeca:near
extern sub_7b0d9c:near
extern unk_858f40:byte
public sub_7b1c14
public loc_7b1c5a
public loc_7b1c64
public loc_7b1c75
public loc_7b1c9d
public loc_7b1ca3
public loc_7b1cd2
public loc_7b1cee
public loc_7b1cf4
public loc_7b1d0f
public loc_7b1d4d
public loc_7b1d57
public loc_7b1d66
public loc_7b1d74
public loc_7b1d87
public loc_7b1d99
public loc_7b1d9b
public loc_7b1d9e
.text segment byte public use32 'CODE'
sub_7b1c14:
push ebp
mov ebp, esp
sub esp, 010h
push ebx
push esi
push edi
mov edi, ecx
and dword ptr [edi + 0F0h], 0
mov eax, dword ptr [edi + 098h]
mov ecx, dword ptr [eax]
mov edx, ecx
and edx, 0FF000000h
cmp edx, 024000000h
jne near ptr loc_7b1d9b
and ecx, 0FFFFFFh
mov dword ptr [ebp - 4], 1
jbe short loc_7b1c75
mov edx, dword ptr [eax + 8]
lea esi, [edx + ecx*4]
mov dword ptr [ebp - 8], ecx
loc_7b1c5a:
mov ebx, dword ptr [edx]
cmp ebx, dword ptr [esi]
je short loc_7b1c64
and dword ptr [ebp - 4], 0
loc_7b1c64:
add esi, 4
add edx, 4
dec dword ptr [ebp - 8]
jne short loc_7b1c5a
cmp dword ptr [ebp - 4], 0
je short loc_7b1c9d
loc_7b1c75:
push 1
push 2
push 0
or ecx, 024000000h
push eax
push ecx
mov ecx, edi
call near ptr sub_7aeeca
fld dword ptr ds:[fMinusOne]
test eax, eax
je near ptr loc_7b1d99
mov dword ptr [ebp - 010h], eax
jmp short loc_7b1ca3
loc_7b1c9d:
fld dword ptr ds:[unk_858f40]
loc_7b1ca3:
mov esi, dword ptr [eax]
mov eax, dword ptr [eax + 8]
mov edx, dword ptr [edi + 014h]
mov ecx, dword ptr [edi + 010h]
and esi, 0FFFFFFh
lea ebx, [eax + esi*4]
mov dword ptr [ebp - 8], ebx
mov ebx, dword ptr [ebx]
mov ebx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [ebx]
mov ebx, dword ptr [ecx + ebx*4]
test byte ptr [ebx + 4], 080h
je short loc_7b1cd2
mov ebx, dword ptr [ebp - 8]
mov dword ptr [ebp - 0Ch], eax
jmp short loc_7b1cee
loc_7b1cd2:
mov ebx, dword ptr [eax]
mov ebx, dword ptr [edx + ebx*4]
mov ebx, dword ptr [ebx]
mov ecx, dword ptr [ecx + ebx*4]
test byte ptr [ecx + 4], 080h
je near ptr loc_7b1d99
mov ecx, dword ptr [ebp - 8]
mov dword ptr [ebp - 0Ch], ecx
mov ebx, eax
loc_7b1cee:
xor ecx, ecx
test esi, esi
jbe short loc_7b1d0f
loc_7b1cf4:
mov eax, dword ptr [ebx + ecx*4]
fld st(0)
mov eax, dword ptr [edx + eax*4]
fcomp qword ptr [eax + 010h]
fnstsw ax
test ah, 044h
jp near ptr loc_7b1d99
inc ecx
cmp ecx, esi
jb short loc_7b1cf4
loc_7b1d0f:
cmp dword ptr [ebp - 4], 0
fstp st(0)
jne short loc_7b1d74
mov eax, dword ptr [edi + 098h]
push 2
push 2
push 0
push eax
mov eax, dword ptr [eax]
and eax, 0FFFFFFh
or eax, 024000000h
push eax
mov ecx, edi
call near ptr sub_7aeeca
test eax, eax
je short loc_7b1d9b
test esi, esi
mov dword ptr [ebp - 4], 1
jbe short loc_7b1d66
mov ecx, dword ptr [eax + 8]
lea edx, [ecx + esi*4]
loc_7b1d4d:
mov ebx, dword ptr [ecx]
cmp ebx, dword ptr [edx]
je short loc_7b1d57
and dword ptr [ebp - 4], 0
loc_7b1d57:
add edx, 4
add ecx, 4
dec esi
jne short loc_7b1d4d
cmp dword ptr [ebp - 4], 0
je short loc_7b1d9b
loc_7b1d66:
push eax
mov esi, eax
mov eax, 060000h
push eax
push dword ptr [ebp - 0Ch]
jmp short loc_7b1d87
loc_7b1d74:
mov esi, dword ptr [ebp - 010h]
mov ecx, dword ptr [edi + 098h]
push esi
mov eax, 060000h
push eax
push dword ptr [ecx + 8]
loc_7b1d87:
push 0
mov ecx, edi
push eax
call near ptr sub_7b0d9c
test eax, eax
jne short loc_7b1d9e
and dword ptr [esi], eax
jmp short loc_7b1d9e
loc_7b1d99:
fstp st(0)
loc_7b1d9b:
xor eax, eax
inc eax
loc_7b1d9e:
pop edi
pop esi
pop ebx
leave
ret
.text ends
end
