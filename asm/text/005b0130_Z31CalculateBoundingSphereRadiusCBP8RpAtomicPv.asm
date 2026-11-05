.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z11RwV3dLengthPK5RwV3d:near
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
public _Z31CalculateBoundingSphereRadiusCBP8RpAtomicPv
public loc_5b0147
public loc_5b015d
public loc_5b0180
public loc_5b01a2
public loc_5b01cc
.text segment byte public use32 'CODE'
_Z31CalculateBoundingSphereRadiusCBP8RpAtomicPv:
sub esp, 0Ch
push edi
mov edi, dword ptr [esp + 014h]
test byte ptr [edi + 04Ch], 2
je short loc_5b0147
push edi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_5b0147:
mov eax, dword ptr [edi + 028h]
mov dword ptr [esp + 014h], eax
test byte ptr [edi + 04Ch], 2
je short loc_5b015d
push edi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_5b015d:
lea ecx, [edi + 01Ch]
mov edx, dword ptr [ecx]
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
push esi
mov esi, dword ptr [edi + 4]
mov dword ptr [esp + 8], edx
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], ecx
mov eax, dword ptr [esi + 4]
test eax, eax
je short loc_5b01a2
nop
loc_5b0180:
lea edx, [esi + 010h]
push edx
push 1
lea eax, [esp + 010h]
push eax
lea ecx, [esp + 014h]
push ecx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
mov esi, dword ptr [esi + 4]
mov eax, dword ptr [esi + 4]
add esp, 010h
test eax, eax
jne short loc_5b0180
loc_5b01a2:
lea edx, [esp + 8]
push edx
call near ptr _Z11RwV3dLengthPK5RwV3d
fadd dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 020h]
add esp, 4
fld st(0)
pop esi
fcomp dword ptr [ecx]
fnstsw ax
test ah, 041h
mov eax, edi
jne short loc_5b01cc
fstp dword ptr [ecx]
pop edi
add esp, 0Ch
ret
loc_5b01cc:
fstp st(0)
pop edi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
