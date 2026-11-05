.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__Sub:near
extern _Z6InvertRK7CMatrixRS_:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZmlRK7CMatrixRK7CVector:near
extern _eh_handler_59fee0:near
extern dummy_4633E0:near
extern fOne:byte
extern fZero:byte
extern unk_85862c:byte
extern unk_85ba50:byte
public _ZN7CObject30SpecialEntityPreCollisionStuffEP9CPhysicalbRbS2_S2_S2_
public loc_59ff49
public loc_59ff66
public loc_59ff84
public loc_59ff9d
public loc_59ffac
public loc_59ffdd
public loc_59ffea
public loc_5a0007
public loc_5a0026
public loc_5a0035
public loc_5a0052
public loc_5a011d
public loc_5a016a
public loc_5a0173
public loc_5a0189
public loc_5a01a2
public loc_5a01b1
public loc_5a01d5
public loc_5a020f
public loc_5a0234
public loc_5a0275
public loc_5a0292
public loc_5a0299
public loc_5a029c
public loc_5a02b7
public loc_5a02c1
.text segment byte public use32 'CODE'
_ZN7CObject30SpecialEntityPreCollisionStuffEP9CPhysicalbRbS2_S2_S2_:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_59fee0
push eax
mov dword ptr fs:[0], esp
sub esp, 060h
push esi
mov esi, dword ptr [esp + 074h]
push edi
mov edi, ecx
cmp dword ptr [edi + 0128h], esi
je near ptr loc_5a0275
cmp dword ptr [esi + 0128h], edi
je near ptr loc_5a0275
mov eax, dword ptr [edi + 0FCh]
cmp eax, esi
push ebx
mov ebx, dword ptr [esp + 088h]
push ebp
je near ptr loc_5a0292
mov ebp, dword ptr [esi + 0FCh]
cmp ebp, edi
je near ptr loc_5a0292
test eax, eax
je short loc_59ff49
cmp eax, ebp
je near ptr loc_5a0292
loc_59ff49:
mov ecx, dword ptr [edi + 040h]
mov eax, ecx
shr eax, 7
and eax, 1
je short loc_59ff66
test cl, 2
jne short loc_59ff66
mov dl, byte ptr [esi + 040h]
test dl, dl
jns near ptr loc_5a0292
loc_59ff66:
test eax, eax
je short loc_59ffac
mov al, byte ptr [esp + 084h]
test al, al
je short loc_59ff84
mov ecx, dword ptr [esp + 088h]
mov byte ptr [ecx], 1
jmp near ptr loc_5a029c
loc_59ff84:
mov edx, dword ptr [edi + 01Ch]
shr edx, 4
test dl, 1
jne short loc_59ff9d
mov eax, dword ptr [esi + 01Ch]
shr eax, 4
test al, 1
je near ptr loc_5a029c
loc_59ff9d:
mov ecx, dword ptr [esp + 094h]
mov byte ptr [ecx], 1
jmp near ptr loc_5a029c
loc_59ffac:
test cl, 060h
jne near ptr loc_5a0234
mov edx, dword ptr [edi + 0140h]
test dh, 1
je short loc_5a0007
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_85ba50]
fnstsw ax
test ah, 5
jnp short loc_59ffdd
mov eax, dword ptr [edi + 01Ch]
shr eax, 4
test al, 1
je short loc_5a0007
loc_59ffdd:
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 2
je short loc_59ffea
cmp al, 3
jne short loc_5a0007
loc_59ffea:
mov byte ptr [ebx], 1
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_5a02c1
mov dword ptr [edi + 0128h], esi
jmp near ptr loc_5a029c
loc_5a0007:
mov cl, byte ptr [esi + 036h]
and cl, 7
cmp cl, 2
jne near ptr loc_5a01b1
mov ax, word ptr [edi + 022h]
cmp ax, 0176h
jb short loc_5a0035
cmp ax, 017Dh
ja short loc_5a0035
loc_5a0026:
mov edx, dword ptr [esp + 088h]
mov byte ptr [edx], 1
jmp near ptr loc_5a029c
loc_5a0035:
cmp byte ptr [edi + 013Ch], 3
je short loc_5a0052
test dl, 040h
jne short loc_5a0052
mov ecx, edi
call near ptr dummy_4633E0
test al, al
jne near ptr loc_5a029c
loc_5a0052:
mov ax, word ptr [esi + 022h]
cmp ax, 0196h
je near ptr loc_5a0189
cmp ax, 01E6h
je near ptr loc_5a0189
cmp ax, 0212h
je near ptr loc_5a0189
cmp byte ptr [edi + 0144h], 014h
jae near ptr loc_5a029c
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, eax
fld dword ptr [ecx + 0Ch]
lea edx, [ecx + 0Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_5a029c
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_5a029c
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_5a029c
xor ebp, ebp
mov dword ptr [esp + 068h], ebp
mov dword ptr [esp + 06Ch], ebp
push ecx
push edx
lea eax, [esp + 018h]
push eax
mov dword ptr [esp + 084h], ebp
call near ptr CVector__Sub
mov eax, dword ptr [edi + 014h]
lea ecx, [esp + 01Ch]
push ecx
push eax
lea edx, [esp + 030h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 028h], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
mov dword ptr [esp + 02Ch], edx
mov eax, dword ptr [eax + 8]
add esp, 018h
cmp ecx, ebp
mov dword ptr [esp + 018h], eax
lea eax, [ecx + 030h]
jne short loc_5a011d
lea eax, [esi + 4]
loc_5a011d:
fld dword ptr [esp + 018h]
fcomp dword ptr [eax + 8]
fnstsw ax
test ah, 5
jnp short loc_5a016a
lea edx, [esp + 028h]
push edx
push ecx
call near ptr _Z6InvertRK7CMatrixRS_
add esp, 8
push eax
lea ecx, [esp + 02Ch]
call near ptr _ZN7CMatrixaSERKS_
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 02Ch]
push ecx
lea edx, [esp + 024h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
add esp, 0Ch
fnstsw ax
test ah, 5
jp short loc_5a0173
loc_5a016a:
mov byte ptr [ebx], 1
mov dword ptr [edi + 0128h], esi
loc_5a0173:
lea ecx, [esp + 028h]
mov dword ptr [esp + 078h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
jmp near ptr loc_5a029c
loc_5a0189:
mov eax, dword ptr [edi + 01Ch]
shr eax, 4
test al, 1
jne short loc_5a01a2
mov ecx, dword ptr [esi + 01Ch]
shr ecx, 4
test cl, 1
je near ptr loc_5a029c
loc_5a01a2:
mov edx, dword ptr [esp + 094h]
mov byte ptr [edx], 1
jmp near ptr loc_5a029c
loc_5a01b1:
cmp word ptr [edi + 022h], 0156h
jne short loc_5a01d5
cmp cl, 3
jne short loc_5a01d5
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 038h]
mov edx, dword ptr [esi + 014h]
fcomp dword ptr [edx + 038h]
fnstsw ax
test ah, 5
jnp near ptr loc_5a0292
loc_5a01d5:
cmp cl, 4
jne near ptr loc_5a029c
mov ecx, dword ptr [esi + 0160h]
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne near ptr loc_5a029c
test ebp, ebp
jne near ptr loc_5a029c
mov eax, dword ptr [esi + 040h]
test al, 4
je short loc_5a020f
test al, 8
je near ptr loc_5a029c
loc_5a020f:
fld dword ptr [esi + 08Ch]
fmul dword ptr ds:[unk_85862c]
fcomp dword ptr [edi + 08Ch]
fnstsw ax
test ah, 041h
jne short loc_5a029c
mov edx, dword ptr [esp + 090h]
mov byte ptr [edx], 1
jmp short loc_5a029c
loc_5a0234:
mov al, byte ptr [esp + 084h]
test al, al
jne near ptr loc_5a0026
mov eax, dword ptr [edi + 01Ch]
shr eax, 4
test al, 1
jne near ptr loc_5a0026
mov esi, dword ptr [esi + 01Ch]
mov ecx, esi
shr ecx, 4
test cl, 1
je short loc_5a029c
mov edx, esi
shr edx, 0Ch
test dl, 1
je near ptr loc_59ff9d
mov eax, dword ptr [esp + 090h]
jmp short loc_5a0299
loc_5a0275:
mov ecx, dword ptr [esp + 084h]
pop edi
mov byte ptr [ecx], 1
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 018h
loc_5a0292:
mov eax, dword ptr [esp + 088h]
loc_5a0299:
mov byte ptr [eax], 1
loc_5a029c:
cmp byte ptr [ebx], 0
jne short loc_5a02c1
mov al, byte ptr [esp + 084h]
test al, al
jne short loc_5a02b7
mov edx, dword ptr [edi + 01Ch]
shr edx, 4
test dl, 1
je short loc_5a02c1
loc_5a02b7:
mov eax, dword ptr [esp + 094h]
mov byte ptr [eax], 1
loc_5a02c1:
mov ecx, dword ptr [esp + 070h]
pop ebp
pop ebx
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 018h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
