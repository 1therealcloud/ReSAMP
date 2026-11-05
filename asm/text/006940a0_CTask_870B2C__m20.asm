.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__GetMatrix:near
extern CPlaceable__SetPositionVector:near
extern _Z11Multiply3x3RK7CMatrixRK7CVector:near
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag:near
extern _ZN7CMatrix7RotateZEf:near
extern _ZN7CMatrixC2ERKS_:near
extern _ZN7CMatrixD2Ev:near
extern _ZN7CMatrixaSERKS_:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern _eh_handler_6940a0:near
extern sub_6930f0:near
public CTask_870B2C__m20
public loc_6940db
public loc_6940ef
public loc_694118
public loc_69412d
public loc_694141
public loc_69416b
public loc_6941a9
public loc_6941ba
public loc_69423e
public loc_69433b
public loc_69433c
public loc_69435d
public loc_694365
.text segment byte public use32 'CODE'
CTask_870B2C__m20:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6940a0
push eax
mov dword ptr fs:[0], esp
sub esp, 060h
push esi
mov esi, ecx
mov eax, dword ptr [esi]
call dword ptr [eax + 010h]
cmp eax, 0134h
jne short loc_6940ef
mov eax, dword ptr [esi + 038h]
test eax, eax
je short loc_6940db
fld dword ptr [esi + 03Ch]
fcomp dword ptr [eax + 020h]
fnstsw ax
test ah, 041h
jne short loc_694141
loc_6940db:
xor al, al
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 4
loc_6940ef:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 010h]
cmp eax, 0135h
jne short loc_694141
mov al, byte ptr [esi + 035h]
test al, al
jne short loc_694141
mov eax, dword ptr [esi + 038h]
test eax, eax
je short loc_694118
fld dword ptr [esi + 03Ch]
fcomp dword ptr [eax + 020h]
fnstsw ax
test ah, 5
jp short loc_694141
loc_694118:
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_69412d
mov eax, dword ptr [esp + 074h]
push 0
push eax
mov ecx, esi
call near ptr sub_6930f0
loc_69412d:
xor al, al
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 4
loc_694141:
mov eax, dword ptr [esi + 8]
test eax, eax
jne short loc_69416b
mov edx, dword ptr [esi]
push eax
mov eax, dword ptr [esp + 078h]
push 1
push eax
mov ecx, esi
call dword ptr [edx + 018h]
xor al, al
pop esi
mov ecx, dword ptr [esp + 060h]
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 4
loc_69416b:
push ebp
mov ebp, dword ptr [eax + 01Ch]
push edi
mov edi, dword ptr [esp + 07Ch]
mov ecx, dword ptr [edi + 01Ch]
xor ecx, ebp
and ecx, 080h
mov edx, ebp
xor edx, ecx
mov dword ptr [eax + 01Ch], edx
mov eax, dword ptr [edi + 0474h]
test ah, 4
jne short loc_6941ba
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_6941a9
mov ecx, dword ptr [esi + 8]
lea edi, [eax + 030h]
push edi
call near ptr CPlaceable__SetPositionVector
jmp near ptr loc_69433c
loc_6941a9:
mov ecx, dword ptr [esi + 8]
add edi, 4
push edi
call near ptr CPlaceable__SetPositionVector
jmp near ptr loc_69433c
loc_6941ba:
test byte ptr [esi + 019h], 010h
push ebx
je short loc_69423e
lea edx, [esi + 0Ch]
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 01Ch], eax
mov eax, dword ptr [edi + 018h]
push eax
mov dword ptr [esp + 024h], ecx
mov dword ptr [esp + 028h], edx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
movzx ecx, byte ptr [esi + 018h]
mov edx, dword ptr [edi + ecx*4 + 0488h]
mov ebp, eax
mov eax, dword ptr [edx + 014h]
push eax
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov ebx, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov edi, eax
shl ebx, 6
add edi, ebx
push edi
push 1
lea ecx, [esp + 034h]
push ecx
lea edx, [esp + 038h]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov ecx, dword ptr [esi + 8]
add esp, 020h
push edi
call near ptr CPlaceable__GetMatrix
mov ecx, eax
call near ptr _ZN7CMatrix12UpdateMatrixEP11RwMatrixTag
mov ecx, dword ptr [esi + 8]
lea eax, [esp + 01Ch]
push eax
call near ptr CPlaceable__SetPositionVector
jmp near ptr loc_69433b
loc_69423e:
lea ecx, [esi + 0Ch]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], edx
mov dword ptr [esp + 014h], eax
mov eax, dword ptr [edi + 014h]
lea edx, [esp + 010h]
push edx
push eax
lea eax, [esp + 024h]
push eax
mov dword ptr [esp + 024h], ecx
call near ptr _Z11Multiply3x3RK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 01Ch], ecx
mov edx, dword ptr [eax + 4]
mov ecx, dword ptr [edi + 018h]
mov dword ptr [esp + 020h], edx
mov eax, dword ptr [eax + 8]
push ecx
mov dword ptr [esp + 028h], eax
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
movzx edx, byte ptr [esi + 018h]
mov ebp, eax
mov eax, dword ptr [edi + edx*4 + 0488h]
mov ecx, dword ptr [eax + 014h]
push ecx
push ebp
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebp
mov ebx, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
mov edi, dword ptr [edi + 014h]
shl ebx, 6
add eax, ebx
add eax, 030h
mov edx, dword ptr [eax]
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 038h], edx
fld dword ptr [esp + 038h]
fadd dword ptr [esp + 02Ch]
mov edx, dword ptr [eax + 8]
mov dword ptr [esp + 03Ch], ecx
mov dword ptr [esp + 040h], edx
fstp dword ptr [esp + 02Ch]
add esp, 01Ch
fld dword ptr [esp + 020h]
push edi
fadd dword ptr [esp + 018h]
lea ecx, [esp + 02Ch]
fstp dword ptr [esp + 018h]
fld dword ptr [esp + 028h]
fadd dword ptr [esp + 01Ch]
fstp dword ptr [esp + 01Ch]
call near ptr _ZN7CMatrixC2ERKS_
mov eax, dword ptr [esi + 01Ch]
push eax
lea ecx, [esp + 02Ch]
mov dword ptr [esp + 07Ch], 0
call near ptr _ZN7CMatrix7RotateZEf
lea ecx, [esp + 028h]
push ecx
mov ecx, dword ptr [esi + 8]
call near ptr CPlaceable__GetMatrix
mov ecx, eax
call near ptr _ZN7CMatrixaSERKS_
mov ecx, dword ptr [esi + 8]
lea edx, [esp + 010h]
push edx
call near ptr CPlaceable__SetPositionVector
lea ecx, [esp + 028h]
mov dword ptr [esp + 078h], 0FFFFFFFFh
call near ptr _ZN7CMatrixD2Ev
loc_69433b:
pop ebx
loc_69433c:
mov edx, dword ptr [esi + 8]
mov eax, dword ptr [edx + 018h]
test eax, eax
pop edi
pop ebp
je short loc_694365
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edx + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_69435d
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_694365
loc_69435d:
lea ecx, [edx + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_694365:
mov ecx, dword ptr [esi + 8]
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov ecx, dword ptr [esp + 064h]
mov al, 1
pop esi
mov dword ptr fs:[0], ecx
add esp, 06Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
