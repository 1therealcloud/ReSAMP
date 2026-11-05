.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern _ZN13CPedModelInfo24CreateHitColModelSkinnedEP7RpClump:near
extern _ZN4CBox3SetERK7CVectorS2_:near
extern _ZN7CSphere3SetEfRK7CVector:near
extern _componentListCar:byte
extern unk_858f08:byte
extern unk_8a6318:byte
public sub_4c7170
public loc_4c718e
public loc_4c71c2
.text segment byte public use32 'CODE'
sub_4c7170:
sub esp, 028h
push ebx
push ebp
push esi
mov esi, ecx
mov eax, dword ptr [esi + 034h]
test eax, eax
push edi
mov edi, dword ptr [esp + 03Ch]
mov dword ptr [esp + 010h], esi
jne short loc_4c718e
push edi
call near ptr _ZN13CPedModelInfo24CreateHitColModelSkinnedEP7RpClump
loc_4c718e:
mov eax, dword ptr [esi + 034h]
mov ecx, dword ptr [eax + 02Ch]
push edi
mov dword ptr [esp + 040h], ecx
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
add esp, 4
mov ebx, eax
mov dword ptr [esp + 020h], 0
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
xor ebp, ebp
mov esi, offset unk_8a6318
loc_4c71c2:
mov edx, dword ptr [esi - 4]
mov eax, dword ptr [esi]
mov ecx, dword ptr [esi + 4]
mov dword ptr [esp + 014h], edx
mov edx, dword ptr [esi - 0Ch]
push edx
push ebx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
mov edi, eax
push ebx
shl edi, 6
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
add edi, eax
push edi
push 1
lea eax, [esp + 028h]
push eax
lea ecx, [esp + 02Ch]
push ecx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov edx, dword ptr [esp + 058h]
mov eax, dword ptr [edx + 8]
mov ecx, dword ptr [esp + 030h]
add eax, ebp
mov dword ptr [eax], ecx
mov edx, dword ptr [esp + 034h]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [esp + 038h]
add esi, 01Ch
add esp, 01Ch
add ebp, 014h
cmp esi, offset _componentListCar
mov dword ptr [eax + 8], ecx
jl short loc_4c71c2
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 028h]
push 3
push ebx
mov dword ptr [esp + 01Ch], edx
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 024h], ecx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebx
mov esi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl esi, 6
add eax, esi
push eax
push 1
lea edx, [esp + 028h]
push edx
lea eax, [esp + 02Ch]
push eax
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov esi, dword ptr [esp + 02Ch]
add esp, 01Ch
lea ecx, [esp + 014h]
push ecx
mov ecx, dword ptr [esi + 034h]
push 03FC00000h
add ecx, 018h
call near ptr _ZN7CSphere3SetEfRK7CVector
fld dword ptr [esp + 014h]
fadd dword ptr ds:[unk_858f08]
mov ecx, dword ptr [esi + 034h]
lea edx, [esp + 020h]
push edx
fstp dword ptr [esp + 024h]
lea eax, [esp + 030h]
fld dword ptr [esp + 01Ch]
push eax
fadd dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 02Ch]
fld dword ptr [esp + 024h]
fadd dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 030h]
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 034h]
fld dword ptr [esp + 020h]
fsub dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 038h]
fld dword ptr [esp + 024h]
fsub dword ptr ds:[unk_858f08]
fstp dword ptr [esp + 03Ch]
call near ptr _ZN4CBox3SetERK7CVectorS2_
mov eax, dword ptr [esi + 034h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 028h
ret 4
db 090h,090h,090h,090h,090h
.text ends
end
