.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z29GetAnimHierarchyFromSkinClumpP7RpClump:near
extern _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy:near
extern unk_858cc4:byte
public _sub_5F01A0
public loc_5f0239
public loc_5f0241
.text segment byte public use32 'CODE'
_sub_5F01A0:
sub esp, 0Ch
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 018h]
push edi
push eax
mov dword ptr [esp + 010h], 0
mov dword ptr [esp + 014h], 0
mov dword ptr [esp + 018h], 0
call near ptr _Z29GetAnimHierarchyFromSkinClumpP7RpClump
mov ecx, dword ptr [esi + 0490h]
mov edx, dword ptr [ecx + 014h]
mov ebx, eax
push edx
push ebx
call near ptr _Z17RpHAnimIDGetIndexP16RpHAnimHierarchyi
push ebx
mov edi, eax
call near ptr _Z30RpHAnimHierarchyGetMatrixArrayP16RpHAnimHierarchy
shl edi, 6
add eax, edi
push eax
push 1
lea eax, [esp + 024h]
push eax
lea ecx, [esp + 028h]
push ecx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov eax, dword ptr [esi + 0530h]
add esp, 020h
cmp eax, 02Ah
pop edi
pop esi
pop ebx
je short loc_5f0241
mov ecx, dword ptr [esp + 010h]
fld dword ptr [ecx + 8]
fcomp dword ptr [esp + 8]
fnstsw ax
test ah, 5
jnp short loc_5f0241
fld dword ptr [esp + 8]
fadd dword ptr ds:[unk_858cc4]
fcomp dword ptr [ecx + 8]
fnstsw ax
test ah, 041h
jne short loc_5f0239
mov al, 2
add esp, 0Ch
ret 4
loc_5f0239:
xor al, al
add esp, 0Ch
ret 4
loc_5f0241:
mov al, 1
add esp, 0Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
