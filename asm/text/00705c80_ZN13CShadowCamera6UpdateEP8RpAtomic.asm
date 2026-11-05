.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13RwCameraClearP8RwCameraP6RwRGBAi:near
extern _Z17RwCameraEndUpdateP8RwCamera:near
extern _Z19RwCameraBeginUpdateP8RwCamera:near
extern _Z27AtomicDefaultRenderCallBackP8RpAtomic:near
extern _ZN13CShadowCamera12InvertRasterEv:near
public _ZN13CShadowCamera6UpdateEP8RpAtomic
public loc_705ce2
public loc_705cf9
public loc_705d15
.text segment byte public use32 'CODE'
_ZN13CShadowCamera6UpdateEP8RpAtomic:
push ecx
mov al, 0FFh
push ebx
mov byte ptr [esp + 4], al
mov byte ptr [esp + 5], al
mov byte ptr [esp + 6], al
mov ebx, ecx
mov ecx, dword ptr [ebx]
push 3
lea eax, [esp + 8]
push eax
push ecx
mov byte ptr [esp + 013h], 0
call near ptr _Z13RwCameraClearP8RwCameraP6RwRGBAi
mov edx, dword ptr [ebx]
push edx
call near ptr _Z19RwCameraBeginUpdateP8RwCamera
add esp, 010h
test eax, eax
je short loc_705d15
push ebp
push esi
mov esi, dword ptr [esp + 014h]
push edi
mov edi, dword ptr [esi + 018h]
mov eax, dword ptr [edi + 8]
mov dword ptr [esp + 018h], eax
and eax, 0FFFFFF03h
mov dword ptr [edi + 8], eax
mov ebp, dword ptr [esi + 048h]
mov eax, offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
mov ecx, eax
test ecx, ecx
mov dword ptr [esi + 048h], eax
jne short loc_705ce2
mov dword ptr [esi + 048h], eax
loc_705ce2:
push esi
call near ptr _Z27AtomicDefaultRenderCallBackP8RpAtomic
add esp, 4
test ebp, ebp
mov dword ptr [esi + 048h], ebp
jne short loc_705cf9
mov dword ptr [esi + 048h], offset _Z27AtomicDefaultRenderCallBackP8RpAtomic
loc_705cf9:
mov edx, dword ptr [esp + 018h]
mov ecx, ebx
mov dword ptr [edi + 8], edx
call near ptr _ZN13CShadowCamera12InvertRasterEv
mov eax, dword ptr [ebx]
push eax
call near ptr _Z17RwCameraEndUpdateP8RwCamera
add esp, 4
pop edi
pop esi
pop ebp
loc_705d15:
mov eax, dword ptr [ebx]
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h
.text ends
end
