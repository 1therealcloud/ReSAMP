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
extern _eh_handler_6d6640:near
extern dummy_4633E0:near
extern fOne:byte
extern fZero:byte
extern sub_532d40:near
extern unk_85ba50:byte
public _ZN8CVehicle30SpecialEntityPreCollisionStuffEP9CPhysicalbRbS2_S2_S2_
public loc_6d668f
public loc_6d66ae
public loc_6d66bd
public loc_6d66ec
public loc_6d6703
public loc_6d6711
public loc_6d6734
public loc_6d6781
public loc_6d679a
public loc_6d67b7
public loc_6d688f
public loc_6d68a9
public loc_6d68f2
public loc_6d6905
public loc_6d6914
public loc_6d691e
public loc_6d6966
public loc_6d6992
public loc_6d699c
public loc_6d69c3
public loc_6d69d8
public loc_6d69e4
public loc_6d69fb
public loc_6d6a09
public loc_6d6a15
public loc_6d6a1f
public loc_6d6a26
.text segment byte public use32 'CODE'
_ZN8CVehicle30SpecialEntityPreCollisionStuffEP9CPhysicalbRbS2_S2_S2_:
push -1
mov eax, dword ptr fs:[0]
push offset _eh_handler_6d6640
push eax
mov dword ptr fs:[0], esp
sub esp, 060h
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [esp + 080h]
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
mov esi, ecx
jne short loc_6d668f
mov eax, dword ptr [edi + 0470h]
test eax, eax
jns short loc_6d668f
cmp dword ptr [edi + 058Ch], esi
jne short loc_6d668f
mov ecx, dword ptr [esp + 088h]
mov byte ptr [ecx], 1
jmp near ptr loc_6d6a26
loc_6d668f:
test byte ptr [esi + 043h], 1
je short loc_6d66bd
mov al, byte ptr [esi + 036h]
shr al, 3
test al, al
je short loc_6d66bd
cmp al, 8
je short loc_6d66bd
mov ecx, edi
call near ptr sub_532d40
test al, al
je short loc_6d66bd
loc_6d66ae:
mov edx, dword ptr [esp + 088h]
mov byte ptr [edx], 1
jmp near ptr loc_6d6a26
loc_6d66bd:
cmp dword ptr [esi + 0128h], edi
je near ptr loc_6d6a15
cmp dword ptr [edi + 0128h], esi
je near ptr loc_6d6a15
cmp dword ptr [esi + 0FCh], edi
jne short loc_6d66ec
mov eax, dword ptr [esp + 08Ch]
mov byte ptr [eax], 1
jmp near ptr loc_6d6a26
loc_6d66ec:
cmp dword ptr [edi + 0FCh], esi
jne short loc_6d6703
mov ecx, dword ptr [esp + 088h]
mov byte ptr [ecx], 1
jmp near ptr loc_6d6a1f
loc_6d6703:
mov edx, dword ptr [esi + 040h]
test dl, 4
je short loc_6d6711
test byte ptr [edi + 040h], 4
jne short loc_6d66ae
loc_6d6711:
mov ebx, dword ptr [esi + 01Ch]
shr ebx, 4
and bl, 1
je short loc_6d6734
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 2
jne short loc_6d6734
mov eax, dword ptr [edi + 040h]
test al, 4
je short loc_6d6734
test al, 8
je near ptr loc_6d69d8
loc_6d6734:
test byte ptr [edi + 040h], 0E0h
jne near ptr loc_6d69e4
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 4
jne near ptr loc_6d6966
mov ecx, dword ptr [edi + 0140h]
test ch, 1
mov ebp, dword ptr [esp + 088h]
je short loc_6d6781
mov eax, dword ptr [edi + 014h]
fld dword ptr [eax + 028h]
fcomp dword ptr ds:[unk_85ba50]
fnstsw ax
test ah, 5
jp short loc_6d6781
mov byte ptr [ebp], 1
mov dword ptr [edi + 0128h], esi
jmp near ptr loc_6d691e
loc_6d6781:
mov ax, word ptr [edi + 022h]
cmp ax, 0176h
jb short loc_6d679a
cmp ax, 017Dh
ja short loc_6d679a
mov byte ptr [ebp], 1
jmp near ptr loc_6d691e
loc_6d679a:
cmp byte ptr [edi + 013Ch], 3
je short loc_6d67b7
test cl, 040h
jne short loc_6d67b7
mov ecx, edi
call near ptr dummy_4633E0
test al, al
jne near ptr loc_6d691e
loc_6d67b7:
mov ax, word ptr [esi + 022h]
cmp ax, 0196h
je near ptr loc_6d6905
cmp ax, 01E6h
je near ptr loc_6d6905
cmp ax, 0212h
je near ptr loc_6d6905
cmp byte ptr [edi + 0144h], 014h
jae near ptr loc_6d691e
cmp dword ptr [esi + 0590h], 9
je near ptr loc_6d691e
mov ecx, edi
call near ptr _ZN7CEntity11GetColModelEv
mov ecx, eax
fld dword ptr [ecx + 0Ch]
lea edx, [ecx + 0Ch]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6d691e
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6d691e
fld dword ptr [ecx + 014h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 5
jp near ptr loc_6d691e
xor ebx, ebx
mov dword ptr [esp + 068h], ebx
mov dword ptr [esp + 06Ch], ebx
push ecx
push edx
lea edx, [esp + 018h]
push edx
mov dword ptr [esp + 084h], ebx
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
cmp ecx, ebx
mov dword ptr [esp + 018h], eax
lea eax, [ecx + 030h]
jne short loc_6d688f
lea eax, [esi + 4]
loc_6d688f:
fld dword ptr [eax + 8]
fcomp dword ptr [esp + 018h]
fnstsw ax
test ah, 041h
jne short loc_6d68a9
mov ecx, dword ptr [esp + 08Ch]
mov byte ptr [ecx], 1
jmp short loc_6d68f2
loc_6d68a9:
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
jp short loc_6d68f2
mov eax, dword ptr [esp + 08Ch]
mov byte ptr [eax], 1
loc_6d68f2:
lea ecx, [esp + 028h]
mov dword ptr [esp + 078h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
jmp short loc_6d691e
loc_6d6905:
test bl, bl
jne short loc_6d6914
mov ecx, dword ptr [edi + 01Ch]
shr ecx, 4
test cl, 1
je short loc_6d691e
loc_6d6914:
mov edx, dword ptr [esp + 094h]
mov byte ptr [edx], 1
loc_6d691e:
mov eax, dword ptr [esp + 08Ch]
cmp byte ptr [eax], 0
jne near ptr loc_6d6a26
cmp byte ptr [ebp], 0
jne near ptr loc_6d6a26
mov ecx, dword ptr [esp + 094h]
cmp byte ptr [ecx], 0
jne near ptr loc_6d6a26
mov edx, dword ptr [edi + 01Ch]
shr edx, 4
test dl, 1
je near ptr loc_6d6a26
mov eax, dword ptr [esp + 090h]
mov byte ptr [eax], 1
jmp near ptr loc_6d6a26
loc_6d6966:
mov ax, word ptr [edi + 022h]
cmp ax, 01B9h
je short loc_6d69d8
cmp ax, 0234h
je short loc_6d69d8
cmp ax, 0252h
je short loc_6d69d8
mov ax, word ptr [esi + 022h]
cmp ax, 01B9h
je short loc_6d6992
cmp ax, 0234h
je short loc_6d6992
cmp ax, 0252h
jne short loc_6d699c
loc_6d6992:
cmp cl, 2
je short loc_6d69d8
cmp cl, 3
je short loc_6d69d8
loc_6d699c:
cmp edi, dword ptr [esi + 04C4h]
je short loc_6d69c3
cmp edi, dword ptr [esi + 04C8h]
je short loc_6d69c3
mov ecx, dword ptr [edi + 01Ch]
shr ecx, 4
test cl, 1
je short loc_6d6a26
mov edx, dword ptr [esp + 090h]
mov byte ptr [edx], 1
jmp short loc_6d6a26
loc_6d69c3:
mov eax, dword ptr [esp + 094h]
or edx, 01000h
mov dword ptr [esi + 040h], edx
mov byte ptr [eax], 1
jmp short loc_6d6a26
loc_6d69d8:
mov ecx, dword ptr [esp + 08Ch]
mov byte ptr [ecx], 1
jmp short loc_6d6a1f
loc_6d69e4:
mov al, byte ptr [esp + 084h]
test al, al
je short loc_6d69fb
mov edx, dword ptr [esp + 08Ch]
mov byte ptr [edx], 1
jmp short loc_6d6a26
loc_6d69fb:
test bl, bl
jne short loc_6d6a09
mov eax, dword ptr [edi + 01Ch]
shr eax, 4
test al, 1
je short loc_6d6a26
loc_6d6a09:
mov ecx, dword ptr [esp + 094h]
mov byte ptr [ecx], 1
jmp short loc_6d6a26
loc_6d6a15:
mov edx, dword ptr [esp + 08Ch]
mov byte ptr [edx], 1
loc_6d6a1f:
or dword ptr [esi + 040h], 01000h
loc_6d6a26:
mov ecx, dword ptr [esp + 070h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 018h
db 090h,090h,090h,090h,090h
.text ends
end
