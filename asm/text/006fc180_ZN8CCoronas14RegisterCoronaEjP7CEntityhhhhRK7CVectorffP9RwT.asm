.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN8CCoronas10NumCoronasE:byte
extern _ZN8CCoronas8aCoronasE:byte
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern __ftol2:near
extern unk_858b40:byte
extern unk_85f070:byte
extern unk_863e0c:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_c3e064:byte
extern unk_c3e068:byte
extern unk_c3e06c:byte
extern unk_c3e070:byte
extern unk_c3e074:byte
extern unk_c3e078:byte
extern unk_c3e080:byte
extern unk_c3e084:byte
extern unk_c3e085:byte
extern unk_c3e086:byte
extern unk_c3e087:byte
extern unk_c3e088:byte
extern unk_c3e089:byte
extern unk_c3e08a:byte
extern unk_c3e08b:byte
extern unk_c3e08c:byte
extern unk_c3e08d:byte
extern unk_c3e08e:byte
extern unk_c3e090:byte
public _ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffP9RwTexturehhhhfbfbfbb
public loc_6fc1a8
public loc_6fc1d4
public loc_6fc1ee
public loc_6fc203
public loc_6fc20e
public loc_6fc25c
public loc_6fc2d6
public loc_6fc2da
public loc_6fc2e0
public loc_6fc2f5
public loc_6fc310
public loc_6fc327
public loc_6fc348
public loc_6fc34f
public loc_6fc374
public loc_6fc470
public loc_6fc4a8
public loc_6fc4ba
public loc_6fc4bb
.text segment byte public use32 'CODE'
_ZN8CCoronas14RegisterCoronaEjP7CEntityhhhhRK7CVectorffP9RwTexturehhhhfbfbfbb:
sub esp, 01Ch
push ebp
push esi
mov esi, dword ptr [esp + 02Ch]
test esi, esi
push edi
je short loc_6fc1d4
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_6fc1a8
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_6fc1a8:
mov ebp, dword ptr [esp + 044h]
mov eax, dword ptr [esi + 014h]
push ebp
push eax
lea ecx, [esp + 024h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 01Ch], edx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], edx
jmp short loc_6fc1ee
loc_6fc1d4:
mov ebp, dword ptr [esp + 044h]
mov eax, ebp
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 010h], ecx
mov dword ptr [esp + 014h], edx
mov dword ptr [esp + 018h], eax
loc_6fc1ee:
mov edi, dword ptr ds:[unk_b6f03c]
test edi, edi
je short loc_6fc203
lea eax, [edi + 030h]
mov esi, eax
mov edx, eax
mov ecx, eax
jmp short loc_6fc20e
loc_6fc203:
mov eax, offset unk_b6f02c
mov esi, eax
mov edx, eax
mov ecx, eax
loc_6fc20e:
fld dword ptr [ecx + 4]
fsub dword ptr [esp + 014h]
fld dword ptr [edx + 4]
fsub dword ptr [esp + 014h]
fmulp st(1), st(0)
fld dword ptr [esi]
fsub dword ptr [esp + 010h]
fld dword ptr [eax]
fsub dword ptr [esp + 010h]
fmulp st(1), st(0)
faddp st(1), st(0)
fld dword ptr [esp + 04Ch]
fmul dword ptr [esp + 04Ch]
fcompp
fnstsw ax
test ah, 5
jnp near ptr loc_6fc4bb
push ebx
mov bl, byte ptr [esp + 06Ch]
test bl, bl
je near ptr loc_6fc2d6
test edi, edi
lea eax, [edi + 030h]
jne short loc_6fc25c
mov eax, offset unk_b6f02c
loc_6fc25c:
fld dword ptr [eax]
fsub dword ptr [esp + 014h]
fld dword ptr [eax + 4]
fsub dword ptr [esp + 018h]
fld dword ptr [eax + 8]
fsub dword ptr [esp + 01Ch]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fst dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_85f070]
fnstsw ax
test ah, 5
jnp near ptr loc_6fc4ba
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 5
jp short loc_6fc2d6
movzx ecx, byte ptr [esp + 044h]
fld dword ptr [esp + 010h]
fsub dword ptr ds:[unk_85f070]
mov dword ptr [esp + 010h], ecx
fimul dword ptr [esp + 010h]
fmul dword ptr ds:[unk_863e0c]
call near ptr __ftol2
mov byte ptr [esp + 044h], al
jmp short loc_6fc2da
loc_6fc2d6:
mov al, byte ptr [esp + 044h]
loc_6fc2da:
mov esi, dword ptr [esp + 030h]
xor ecx, ecx
loc_6fc2e0:
movzx edx, cx
imul edx, edx, 03Ch
cmp dword ptr [edx + unk_c3e064], esi
je short loc_6fc2f5
inc ecx
cmp cx, 040h
jb short loc_6fc2e0
loc_6fc2f5:
cmp cx, 040h
mov dl, 1
jne near ptr loc_6fc470
test al, al
je near ptr loc_6fc4ba
xor ecx, ecx
jmp short loc_6fc310
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_6fc310:
movzx eax, cx
imul eax, eax, 03Ch
mov edi, dword ptr [eax + unk_c3e064]
test edi, edi
je short loc_6fc327
inc ecx
cmp cx, 040h
jb short loc_6fc310
loc_6fc327:
cmp cx, 040h
je near ptr loc_6fc4ba
mov al, byte ptr [esp + 074h]
movzx ecx, cx
imul ecx, ecx, 03Ch
test al, al
jne short loc_6fc348
mov byte ptr [ecx + unk_c3e088], 0
jmp short loc_6fc34f
loc_6fc348:
mov byte ptr [ecx + unk_c3e088], 0FFh
loc_6fc34f:
or byte ptr [ecx + unk_c3e08c], 2
and byte ptr [ecx + unk_c3e08e], 0FBh
mov eax, dword ptr ds:[_ZN8CCoronas10NumCoronasE]
inc eax
mov byte ptr [ecx + unk_c3e08d], dl
mov dword ptr [ecx + unk_c3e064], esi
mov dword ptr ds:[_ZN8CCoronas10NumCoronasE], eax
loc_6fc374:
mov al, byte ptr [esp + 038h]
mov byte ptr [ecx + unk_c3e084], al
mov al, byte ptr [esp + 03Ch]
mov byte ptr [ecx + unk_c3e085], al
mov al, byte ptr [esp + 040h]
mov byte ptr [ecx + unk_c3e086], al
mov al, byte ptr [esp + 044h]
mov byte ptr [ecx + unk_c3e087], al
mov esi, dword ptr [ebp]
lea eax, [ecx + _ZN8CCoronas8aCoronasE]
mov dword ptr [eax], esi
mov esi, dword ptr [ebp + 4]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [eax + 8], esi
mov eax, dword ptr [esp + 04Ch]
mov dword ptr [ecx + unk_c3e06c], eax
mov eax, dword ptr [esp + 068h]
mov dword ptr [ecx + unk_c3e070], eax
mov eax, dword ptr [esp + 050h]
mov dword ptr [ecx + unk_c3e074], eax
mov eax, dword ptr [esp + 054h]
mov dword ptr [ecx + unk_c3e068], eax
mov al, byte ptr [esp + 058h]
mov byte ptr [ecx + unk_c3e08a], al
mov al, byte ptr [esp + 05Ch]
mov byte ptr [ecx + unk_c3e08b], al
mov al, byte ptr [ecx + unk_c3e08c]
xor al, byte ptr [esp + 060h]
mov byte ptr [ecx + unk_c3e089], dl
and al, dl
xor byte ptr [ecx + unk_c3e08c], al
mov eax, dword ptr [esp + 070h]
mov dword ptr [ecx + unk_c3e078], eax
mov eax, dword ptr [esp + 078h]
mov dword ptr [ecx + unk_c3e080], eax
mov al, byte ptr [esp + 080h]
and al, dl
mov dl, byte ptr [esp + 07Ch]
shl al, 2
and dl, 1
or al, dl
mov dl, byte ptr [ecx + unk_c3e08e]
shl al, 1
and dl, 0F4h
or al, dl
mov edx, dword ptr [esp + 034h]
and bl, 1
or al, bl
test edx, edx
mov byte ptr [ecx + unk_c3e08e], al
je short loc_6fc4a8
or al, 010h
mov byte ptr [ecx + unk_c3e08e], al
lea eax, [ecx + unk_c3e090]
push eax
mov ecx, edx
mov dword ptr [eax], edx
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
pop ebx
pop edi
pop esi
pop ebp
add esp, 01Ch
ret
loc_6fc470:
movzx ecx, cx
imul ecx, ecx, 03Ch
cmp byte ptr [ecx + unk_c3e088], 0
jne near ptr loc_6fc374
test al, al
jne near ptr loc_6fc374
mov eax, dword ptr ds:[_ZN8CCoronas10NumCoronasE]
pop ebx
pop edi
dec eax
pop esi
mov dword ptr [ecx + unk_c3e064], 0
mov dword ptr ds:[_ZN8CCoronas10NumCoronasE], eax
pop ebp
add esp, 01Ch
ret
loc_6fc4a8:
and al, 0EFh
mov byte ptr [ecx + unk_c3e08e], al
mov dword ptr [ecx + unk_c3e090], 0
loc_6fc4ba:
pop ebx
loc_6fc4bb:
pop edi
pop esi
pop ebp
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
