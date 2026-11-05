.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14RwFrameDestroyP7RwFrame:near
extern _Z15RpAtomicDestroyP8RpAtomic:near
public _ZN9C3dMarker18DeleteMarkerObjectEv
.text segment byte public use32 'CODE'
_ZN9C3dMarker18DeleteMarkerObjectEv:
push ebx
push esi
mov esi, ecx
mov eax, dword ptr [esi + 048h]
xor ebx, ebx
push edi
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 060h], ebx
mov byte ptr [esi + 052h], bl
mov byte ptr [esi + 053h], bl
mov word ptr [esi + 050h], 0101h
mov edi, dword ptr [eax + 4]
push eax
call near ptr _Z15RpAtomicDestroyP8RpAtomic
push edi
call near ptr _Z14RwFrameDestroyP7RwFrame
add esp, 8
pop edi
mov dword ptr [esi + 048h], ebx
pop esi
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
