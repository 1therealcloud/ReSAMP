.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _Z24RpClumpGetBoundingSphereP7RpClumpP8RwSphereb:near
extern _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic:near
extern _ZN13CShadowCamera10SetFrustumEf:near
extern _ZN13CShadowCamera9SetCenterEP5RwV3d:near
extern _ZN15CRealTimeShadow7DestroyEv:near
extern unk_858f14:byte
public _ZN15CRealTimeShadow17SetShadowedObjectEP9CPhysical
public loc_70657d
public loc_70658c
public loc_7065c6
public loc_7065f0
public loc_7065f7
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow17SetShadowedObjectEP9CPhysical:
mov eax, dword ptr [esp + 4]
push esi
mov esi, ecx
push edi
mov dword ptr [esi], eax
mov edi, dword ptr [eax + 018h]
test edi, edi
je near ptr loc_7065f7
movzx eax, byte ptr [edi]
test eax, eax
mov dword ptr [esi + 024h], eax
jbe near ptr loc_7065f0
cmp eax, 2
ja near ptr loc_7065f0
dec eax
push ebx
je short loc_70657d
dec eax
jne short loc_7065c6
push 1
lea ebx, [esi + 02Ch]
push ebx
push edi
call near ptr _Z24RpClumpGetBoundingSphereP7RpClumpP8RwSphereb
mov eax, dword ptr [esi + 038h]
mov dword ptr [esi + 048h], eax
mov ecx, dword ptr [edi + 4]
add ecx, 010h
push ecx
push 1
lea edx, [esi + 03Ch]
push ebx
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 01Ch
jmp short loc_7065c6
loc_70657d:
test byte ptr [edi + 04Ch], 2
je short loc_70658c
push edi
call near ptr _Z33_rpAtomicResyncInterpolatedSphereP8RpAtomic
add esp, 4
loc_70658c:
lea eax, [esi + 02Ch]
lea ecx, [edi + 01Ch]
mov ebx, dword ptr [ecx]
mov edx, eax
mov dword ptr [edx], ebx
mov ebx, dword ptr [ecx + 4]
mov dword ptr [edx + 4], ebx
mov ebx, dword ptr [ecx + 8]
mov dword ptr [edx + 8], ebx
mov ecx, dword ptr [ecx + 0Ch]
mov dword ptr [edx + 0Ch], ecx
mov edx, dword ptr [esi + 038h]
mov dword ptr [esi + 048h], edx
mov ecx, dword ptr [edi + 4]
add ecx, 010h
push ecx
push 1
push eax
lea edx, [esi + 03Ch]
push edx
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
loc_7065c6:
fld dword ptr [esi + 038h]
push ecx
fmul dword ptr ds:[unk_858f14]
lea edi, [esi + 8]
mov ecx, edi
fstp dword ptr [esp]
call near ptr _ZN13CShadowCamera10SetFrustumEf
add esi, 03Ch
push esi
mov ecx, edi
call near ptr _ZN13CShadowCamera9SetCenterEP5RwV3d
pop ebx
pop edi
mov al, 1
pop esi
ret 4
loc_7065f0:
mov ecx, esi
call near ptr _ZN15CRealTimeShadow7DestroyEv
loc_7065f7:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h
.text ends
end
