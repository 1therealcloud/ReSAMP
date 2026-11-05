.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z14GetFirstAtomicP7RpClump:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _ZN13CShadowCamera12InvertRasterEv:near
extern sub_705620:near
public _ZN13CShadowCamera6UpdateEP7RpClump
public loc_705c6a
.text segment byte public use32 'CODE'
_ZN13CShadowCamera6UpdateEP7RpClump:
push ecx
mov al, 0FFh
push esi
mov byte ptr [esp + 4], al
mov byte ptr [esp + 5], al
mov byte ptr [esp + 6], al
mov esi, ecx
mov ecx, dword ptr [esi]
push 3
lea eax, [esp + 8]
push eax
push ecx
mov byte ptr [esp + 013h], 0
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
mov edx, dword ptr [esi]
push edx
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 010h
test eax, eax
je short loc_705c6a
push ebx
push ebp
mov ebp, dword ptr [esp + 014h]
push edi
push ebp
call near ptr _Z14GetFirstAtomicP7RpClump
mov edi, dword ptr [eax + 018h]
mov ebx, dword ptr [edi + 8]
push 0
mov eax, ebx
and eax, 0FFFFFF13h
push offset sub_705620
push ebp
mov dword ptr [edi + 8], eax
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
add esp, 010h
mov ecx, esi
mov dword ptr [edi + 8], ebx
call near ptr _ZN13CShadowCamera12InvertRasterEv
mov ecx, dword ptr [esi]
push ecx
call near ptr _Z17RwCameraEndUpdateP8RwCamera
add esp, 4
pop edi
pop ebp
pop ebx
loc_705c6a:
mov eax, dword ptr [esi]
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
