.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11RwV3dLengthPK5RwV3d:near
extern _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_:near
extern _ZN10FxSystem_c4PlayEv:near
extern _ZN10FxSystem_c4StopEv:near
extern _ZN10FxSystem_c9DoFxAudioE7CVector:near
extern _ZN11FxManager_c16FxRwMatrixCreateEv:near
extern _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag:near
extern _rand:near
extern fZero:byte
extern g_fxMan:byte
extern sub_4aaf30:near
extern unk_858c84:byte
extern unk_858cdc:byte
extern unk_858fc4:byte
extern unk_859aa0:byte
public _ZN10FxSystem_c6UpdateEP8RwCameraf
public loc_4aaf8c
public loc_4aafa0
public loc_4aafc1
public loc_4aafcf
public loc_4ab056
public loc_4ab058
public loc_4ab08b
public loc_4ab0c0
public loc_4ab0cc
public loc_4ab0ce
public loc_4ab10a
public loc_4ab111
public loc_4ab140
public loc_4ab194
public loc_4ab1b8
public loc_4ab1c5
public loc_4ab1d5
public loc_4ab1dc
public loc_4ab1e3
public loc_4ab1e5
public loc_4ab1f9
public loc_4ab210
.text segment byte public use32 'CODE'
_ZN10FxSystem_c6UpdateEP8RwCameraf:
sub esp, 010h
push ebx
push ebp
mov ebp, ecx
mov al, byte ptr [ebp + 051h]
cmp al, 3
push esi
push edi
jne short loc_4aaf8c
mov al, 1
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 8
loc_4aaf8c:
cmp al, 2
jne short loc_4aafa0
mov byte ptr [ebp + 051h], 3
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 010h
ret 8
loc_4aafa0:
mov ecx, offset g_fxMan
call near ptr _ZN11FxManager_c16FxRwMatrixCreateEv
mov ebx, eax
mov eax, dword ptr [ebp + 0Ch]
test eax, eax
jne short loc_4aafc1
lea esi, [ebp + 010h]
mov ecx, 010h
mov edi, ebx
rep movsd
jmp short loc_4aafcf
loc_4aafc1:
push eax
lea eax, [ebp + 010h]
push eax
push ebx
call near ptr _Z16RwMatrixMultiplyP11RwMatrixTagPKS_S2_
add esp, 0Ch
loc_4aafcf:
mov ecx, dword ptr [ebp + 058h]
mov edx, dword ptr [esp + 024h]
mov esi, dword ptr [edx + 4]
mov dword ptr [esp + 010h], ecx
push ebx
mov ecx, offset g_fxMan
add esi, 040h
lea edi, [ebx + 030h]
call near ptr _ZN11FxManager_c17FxRwMatrixDestroyEP11RwMatrixTag
fld dword ptr [esi]
fsub dword ptr [edi]
lea eax, [esp + 014h]
push eax
fstp dword ptr [esp + 018h]
fld dword ptr [esi + 4]
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [esi + 8]
fsub dword ptr [edi + 8]
fstp dword ptr [esp + 020h]
call near ptr _Z11RwV3dLengthPK5RwV3d
fst dword ptr [ebp + 058h]
mov eax, dword ptr [ebp + 8]
movzx ecx, word ptr [eax + 018h]
mov dword ptr [esp + 028h], ecx
mov cl, byte ptr [eax + 01Ah]
add esp, 4
fild dword ptr [esp + 024h]
xor bl, bl
test cl, cl
fmul dword ptr ds:[unk_859aa0]
fstp dword ptr [esp + 024h]
je near ptr loc_4ab0cc
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_4ab056
mov ecx, ebp
call near ptr sub_4aaf30
test al, al
jne short loc_4ab0ce
loc_4ab056:
mov bl, 1
loc_4ab058:
cmp byte ptr [ebp + 050h], 1
jne short loc_4ab08b
fld dword ptr [ebp + 058h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp short loc_4ab08b
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 1
jne short loc_4ab08b
mov eax, dword ptr [ebp + 8]
cmp byte ptr [eax + 01Ah], 3
jne short loc_4ab08b
mov ecx, ebp
call near ptr _ZN10FxSystem_c4PlayEv
loc_4ab08b:
mov al, byte ptr [ebp + 062h]
shl bl, 4
xor bl, al
and bl, 010h
mov cl, al
mov al, byte ptr [ebp + 050h]
xor cl, bl
test al, al
mov byte ptr [ebp + 062h], cl
jne short loc_4ab0c0
mov ecx, dword ptr [edi]
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov edx, dword ptr [edi + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [edi + 8]
mov dword ptr [eax + 8], ecx
mov ecx, ebp
call near ptr _ZN10FxSystem_c9DoFxAudioE7CVector
loc_4ab0c0:
pop edi
pop esi
pop ebp
xor al, al
pop ebx
add esp, 010h
ret 8
loc_4ab0cc:
fstp st(0)
loc_4ab0ce:
mov al, byte ptr [ebp + 050h]
test al, al
jne short loc_4ab058
movzx edx, word ptr [ebp + 060h]
mov al, byte ptr [ebp + 052h]
test al, al
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858cdc]
fmul dword ptr [esp + 028h]
fstp dword ptr [esp + 028h]
je short loc_4ab10a
movzx eax, word ptr [ebp + 05Ch]
mov dword ptr [esp + 024h], eax
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859aa0]
jmp short loc_4ab111
loc_4ab10a:
fld dword ptr [esp + 028h]
fadd dword ptr [ebp + 054h]
loc_4ab111:
mov ecx, dword ptr [ebp + 8]
fstp dword ptr [ebp + 054h]
mov dl, byte ptr [ecx + 01Ah]
cmp dl, 2
jne short loc_4ab194
fld dword ptr [ecx + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4ab194
fld dword ptr [ebp + 054h]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_4ab140
or byte ptr [ebp + 062h], 8
loc_4ab140:
fld dword ptr [ecx + 0Ch]
fadd dword ptr [ebp + 064h]
fcom dword ptr [ebp + 054h]
fnstsw ax
test ah, 5
jp near ptr loc_4ab1e3
fld dword ptr [ebp + 054h]
mov esi, dword ptr [ebp + 8]
fsub st(0), st(1)
fstp dword ptr [ebp + 054h]
fstp st(0)
call near ptr _rand
cdq
mov ecx, 02710h
idiv ecx
mov al, byte ptr [ebp + 062h]
and al, 0F7h
mov dword ptr [esp + 024h], edx
fild dword ptr [esp + 024h]
fmul dword ptr ds:[unk_858fc4]
fld dword ptr [esi + 014h]
fsub dword ptr [esi + 010h]
fmulp st(1), st(0)
fadd dword ptr [esi + 010h]
mov byte ptr [ebp + 062h], al
fstp dword ptr [ebp + 064h]
jmp short loc_4ab1e5
loc_4ab194:
fld dword ptr [ebp + 054h]
fcomp dword ptr [ecx + 0Ch]
fnstsw ax
test ah, 041h
jne short loc_4ab1e5
test dl, dl
jne short loc_4ab1b8
cmp byte ptr [ebp + 051h], 1
mov ecx, ebp
jne short loc_4ab1dc
call near ptr _ZN10FxSystem_c4StopEv
mov byte ptr [ebp + 051h], 2
jmp short loc_4ab1e5
loc_4ab1b8:
cmp dl, 1
jne short loc_4ab1c5
mov edx, dword ptr [ecx + 0Ch]
mov dword ptr [ebp + 054h], edx
jmp short loc_4ab1e5
loc_4ab1c5:
cmp dl, 2
jne short loc_4ab1d5
fld dword ptr [ebp + 054h]
fsub dword ptr [ecx + 0Ch]
fstp dword ptr [ebp + 054h]
jmp short loc_4ab1e5
loc_4ab1d5:
cmp dl, 3
jne short loc_4ab1e5
mov ecx, ebp
loc_4ab1dc:
call near ptr _ZN10FxSystem_c4StopEv
jmp short loc_4ab1e5
loc_4ab1e3:
fstp st(0)
loc_4ab1e5:
test byte ptr [ebp + 062h], 010h
je short loc_4ab1f9
fld dword ptr [esp + 028h]
fadd dword ptr ds:[unk_858c84]
fstp dword ptr [esp + 028h]
loc_4ab1f9:
mov eax, dword ptr [ebp + 8]
mov cl, byte ptr [eax + 01Bh]
xor esi, esi
test cl, cl
jle near ptr loc_4ab08b
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_4ab210:
mov eax, dword ptr [esp + 028h]
mov ecx, dword ptr [ebp + 078h]
mov ecx, dword ptr [ecx + esi*4]
mov edx, dword ptr [ecx]
push eax
mov eax, dword ptr [ebp + 054h]
push eax
call dword ptr [edx + 8]
mov ecx, dword ptr [ebp + 8]
movsx edx, byte ptr [ecx + 01Bh]
inc esi
cmp esi, edx
jl short loc_4ab210
jmp near ptr loc_4ab08b
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
