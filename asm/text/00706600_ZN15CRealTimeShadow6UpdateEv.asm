.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag:near
extern _ZN13CShadowCamera10RasterBlurEP8RwRasteri:near
extern _ZN13CShadowCamera14RasterGradientEP8RwRaster:near
extern _ZN13CShadowCamera14RasterResampleEP8RwRaster:near
extern _ZN13CShadowCamera6UpdateEP7RpClump:near
extern _ZN13CShadowCamera6UpdateEP8RpAtomic:near
extern _ZN13CShadowCamera9SetCenterEP5RwV3d:near
extern unk_c40394:byte
extern unk_c4039c:byte
public _ZN15CRealTimeShadow6UpdateEv
public loc_706624
public loc_70663a
public loc_706642
public loc_706669
public loc_706676
public loc_70668c
public loc_70669f
public loc_7066b1
public loc_7066bd
.text segment byte public use32 'CODE'
_ZN15CRealTimeShadow6UpdateEv:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 024h]
dec eax
je short loc_706624
dec eax
jne short loc_706642
mov eax, dword ptr [esi]
mov ecx, dword ptr [eax + 018h]
mov edx, dword ptr [ecx + 4]
add edx, 010h
push edx
push 1
lea eax, [esi + 02Ch]
push eax
lea ecx, [esi + 03Ch]
push ecx
jmp short loc_70663a
loc_706624:
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 018h]
mov ecx, dword ptr [eax + 4]
add ecx, 010h
push ecx
push 1
lea edx, [esi + 02Ch]
push edx
lea eax, [esi + 03Ch]
push eax
loc_70663a:
call near ptr _Z20RwV3dTransformPointsP5RwV3dPKS_iPK11RwMatrixTag
add esp, 010h
loc_706642:
push edi
lea ecx, [esi + 03Ch]
lea edi, [esi + 8]
push ecx
mov ecx, edi
call near ptr _ZN13CShadowCamera9SetCenterEP5RwV3d
mov eax, dword ptr [esi + 024h]
dec eax
je short loc_706669
dec eax
jne short loc_706676
mov edx, dword ptr [esi]
mov eax, dword ptr [edx + 018h]
push eax
mov ecx, edi
call near ptr _ZN13CShadowCamera6UpdateEP7RpClump
jmp short loc_706676
loc_706669:
mov ecx, dword ptr [esi]
mov edx, dword ptr [ecx + 018h]
push edx
mov ecx, edi
call near ptr _ZN13CShadowCamera6UpdateEP8RpAtomic
loc_706676:
mov eax, dword ptr [edi]
mov cl, byte ptr [esi + 010h]
test cl, cl
mov eax, dword ptr [eax + 060h]
pop edi
je short loc_70668c
push eax
lea ecx, [esi + 014h]
call near ptr _ZN13CShadowCamera14RasterResampleEP8RwRaster
loc_70668c:
mov ecx, dword ptr [esi + 01Ch]
test ecx, ecx
jbe short loc_70669f
push ecx
push eax
mov ecx, offset unk_c40394
call near ptr _ZN13CShadowCamera10RasterBlurEP8RwRasteri
loc_70669f:
mov cl, byte ptr [esi + 020h]
test cl, cl
je short loc_7066b1
push eax
mov ecx, offset unk_c4039c
call near ptr _ZN13CShadowCamera14RasterGradientEP8RwRaster
loc_7066b1:
mov al, byte ptr [esi + 010h]
test al, al
je short loc_7066bd
mov eax, dword ptr [esi + 018h]
pop esi
ret
loc_7066bd:
mov eax, dword ptr [esi + 0Ch]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
