.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern _Z15CalcScreenCoorsRK7CVectorPS_:near
extern _Z15CalcScreenCoorsRK7CVectorPS_PfS3_:near
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf:near
extern _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZNK7CEntity14GetBoundCentreER7CVector:near
extern _ZmlRK7CMatrixRK7CVector:near
extern unk_858b34:byte
extern unk_858c20:byte
extern unk_858ca4:byte
extern unk_c73cc0:byte
extern unk_c78610:byte
public _ZN7CEntity16IsEntityOccludedEv
public loc_71fb3c
public loc_71fb40
public loc_71fb80
public loc_71fbf8
public loc_71fc32
public loc_71fc94
public loc_71fc96
public loc_71fcbe
public loc_71fd41
public loc_71fd43
public loc_71fd7f
public loc_71fe03
public loc_71fe05
public loc_71fe42
public loc_71ff0d
public loc_71ffbc
public loc_71ffbe
public loc_72006c
public loc_720089
public loc_720096
.text segment byte public use32 'CODE'
_ZN7CEntity16IsEntityOccludedEv:
sub esp, 0ACh
push ebx
push ebp
push esi
push edi
lea eax, [esp + 038h]
push eax
mov esi, ecx
call near ptr _ZNK7CEntity14GetBoundCentreER7CVector
mov eax, dword ptr ds:[unk_c73cc0]
test eax, eax
je near ptr loc_720089
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 030h]
push edx
lea eax, [esp + 04Ch]
push eax
lea ecx, [esp + 044h]
push ecx
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_PfS3_
add esp, 010h
test al, al
je near ptr loc_720089
fld dword ptr [esp + 02Ch]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_71fb3c
fld dword ptr [esp + 02Ch]
jmp short loc_71fb40
loc_71fb3c:
fld dword ptr [esp + 01Ch]
loc_71fb40:
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [eax + 014h]
mov eax, dword ptr ds:[unk_c73cc0]
test eax, eax
fld dword ptr [ecx + 024h]
mov dword ptr [esp + 01Ch], 0
fmul st(0), st(1)
fmul dword ptr ds:[unk_858c20]
fstp dword ptr [esp + 034h]
fstp st(0)
jle near ptr loc_720089
mov ebp, offset unk_c78610
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_71fb80:
movsx edx, word ptr [esi + 022h]
fld dword ptr [esp + 04Ch]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edi, dword ptr [eax + 014h]
mov dword ptr [esp + 030h], eax
movsx eax, word ptr [ebp + 078h]
fsub dword ptr [edi + 024h]
mov dword ptr [esp + 02Ch], eax
fild dword ptr [esp + 02Ch]
fcompp
fnstsw ax
test ah, 5
jp near ptr loc_72006c
mov ecx, dword ptr [esp + 034h]
mov ebx, dword ptr [esp + 048h]
mov edx, dword ptr [esp + 044h]
push ecx
push ebx
push edx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je short loc_71fbf8
mov eax, dword ptr [edi + 024h]
mov edx, dword ptr [esp + 038h]
push eax
mov eax, dword ptr [esp + 040h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 050h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
test al, al
jne near ptr loc_720096
loc_71fbf8:
mov eax, dword ptr [esp + 044h]
push 0
push ebx
push eax
mov ecx, ebp
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je near ptr loc_72006c
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esp + 030h]
mov edi, dword ptr [ecx + 014h]
xor bl, bl
test eax, eax
jne short loc_71fc32
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov edx, dword ptr [esi + 014h]
push edx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_71fc32:
mov eax, dword ptr [esi + 014h]
push edi
push eax
lea ecx, [esp + 018h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
lea edx, [esp + 02Ch]
push edx
lea eax, [esp + 020h]
push eax
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_
add esp, 014h
test al, al
je short loc_71fc94
mov ecx, dword ptr [esp + 024h]
mov edx, dword ptr [esp + 020h]
push 0
push ecx
push edx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je short loc_71fc94
mov ecx, dword ptr [esp + 010h]
mov edx, dword ptr [esp + 014h]
push 0
sub esp, 0Ch
mov eax, esp
mov dword ptr [eax], ecx
mov ecx, dword ptr [esp + 028h]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
test al, al
jne short loc_71fc96
loc_71fc94:
mov bl, 1
loc_71fc96:
movsx edx, word ptr [esi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edi, dword ptr [eax + 014h]
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_71fcbe
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_71fcbe:
mov eax, dword ptr [esi + 014h]
add edi, 0Ch
push edi
push eax
lea edx, [esp + 088h]
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
test bl, bl
mov dword ptr [esp + 018h], eax
jne short loc_71fd41
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 014h]
push edx
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_
add esp, 8
test al, al
je short loc_71fd41
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
push 0
push eax
push ecx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je short loc_71fd41
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov ecx, ebp
mov dword ptr [edx + 8], eax
call near ptr _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
test al, al
jne short loc_71fd43
loc_71fd41:
mov bl, 1
loc_71fd43:
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
mov eax, dword ptr [eax]
mov dword ptr [esp + 050h], eax
fstp dword ptr [esp + 054h]
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 058h]
jne short loc_71fd7f
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_71fd7f:
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 050h]
push edx
push eax
lea eax, [esp + 0ACh]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
test bl, bl
mov dword ptr [esp + 018h], eax
jne short loc_71fe03
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 014h]
push edx
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_
add esp, 8
test al, al
je short loc_71fe03
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
push 0
push eax
push ecx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je short loc_71fe03
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov ecx, ebp
mov dword ptr [edx + 8], eax
call near ptr _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
test al, al
jne short loc_71fe05
loc_71fe03:
mov bl, 1
loc_71fe05:
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 8]
fld dword ptr [eax + 4]
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [esp + 068h], eax
fstp dword ptr [esp + 06Ch]
mov eax, dword ptr [esi + 014h]
test eax, eax
fstp dword ptr [esp + 070h]
jne short loc_71fe42
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov ecx, dword ptr [esi + 014h]
push ecx
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_71fe42:
mov eax, dword ptr [esi + 014h]
lea edx, [esp + 068h]
push edx
push eax
lea eax, [esp + 094h]
push eax
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
add esp, 0Ch
test bl, bl
mov dword ptr [esp + 018h], eax
jne near ptr loc_72006c
lea ecx, [esp + 020h]
push ecx
lea edx, [esp + 014h]
push edx
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_
add esp, 8
test al, al
je near ptr loc_72006c
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 020h]
push 0
push eax
push ecx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je near ptr loc_72006c
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
push 0
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [esp + 028h]
mov dword ptr [edx + 4], ecx
mov ecx, ebp
mov dword ptr [edx + 8], eax
call near ptr _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
test al, al
je near ptr loc_72006c
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ecx, dword ptr [edx + 014h]
fld dword ptr [ecx + 0Ch]
fsub dword ptr [ecx]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
je short loc_71ff0d
fld dword ptr [ecx + 010h]
fsub dword ptr [ecx + 4]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
jne near ptr loc_720096
loc_71ff0d:
fld dword ptr [ecx + 014h]
fsub dword ptr [ecx + 8]
fcomp dword ptr ds:[unk_858ca4]
fnstsw ax
test ah, 041h
jne near ptr loc_720096
mov eax, dword ptr [edx + 014h]
fld dword ptr [eax + 014h]
mov edx, dword ptr [eax]
fld dword ptr [eax + 4]
lea eax, [esp + 05Ch]
fstp dword ptr [esp + 060h]
push eax
mov ecx, esi
fstp dword ptr [esp + 068h]
mov dword ptr [esp + 060h], edx
call near ptr CPlaceable__GetMatrix
push eax
lea ecx, [esp + 0A0h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 8]
lea eax, [esp + 02Ch]
push eax
lea ecx, [esp + 020h]
push ecx
mov dword ptr [esp + 02Ch], edx
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_
add esp, 014h
test al, al
je short loc_71ffbc
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push 0
push edx
push eax
mov ecx, ebp
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je short loc_71ffbc
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
test al, al
jne short loc_71ffbe
loc_71ffbc:
mov bl, 1
loc_71ffbe:
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
mov edx, dword ptr [eax + 0Ch]
mov ecx, esi
fld dword ptr [eax + 014h]
fld dword ptr [eax + 4]
lea eax, [esp + 074h]
fstp dword ptr [esp + 078h]
push eax
mov dword ptr [esp + 078h], edx
fstp dword ptr [esp + 080h]
call near ptr CPlaceable__GetMatrix
push eax
lea ecx, [esp + 0B8h]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esp + 01Ch], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 020h], ecx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
test bl, bl
mov dword ptr [esp + 018h], edx
jne short loc_72006c
lea eax, [esp + 020h]
push eax
lea ecx, [esp + 014h]
push ecx
call near ptr _Z15CalcScreenCoorsRK7CVectorPS_
add esp, 8
test al, al
je short loc_72006c
mov edx, dword ptr [esp + 024h]
mov eax, dword ptr [esp + 020h]
push 0
push edx
push eax
mov ecx, ebp
call near ptr _ZN15CActiveOccluder26IsPointWithinOcclusionAreaEfff
test al, al
je short loc_72006c
mov edx, dword ptr [esp + 010h]
mov eax, dword ptr [esp + 014h]
push 0
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 028h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
mov ecx, ebp
call near ptr _ZN15CActiveOccluder21IsPointBehindOccluderE7CVectorf
test al, al
jne short loc_720096
loc_72006c:
mov eax, dword ptr [esp + 01Ch]
mov ecx, dword ptr ds:[unk_c73cc0]
inc eax
add ebp, 0ACh
cmp eax, ecx
mov dword ptr [esp + 01Ch], eax
jl near ptr loc_71fb80
loc_720089:
xor al, al
pop edi
pop esi
pop ebp
pop ebx
add esp, 0ACh
ret
loc_720096:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 0ACh
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
