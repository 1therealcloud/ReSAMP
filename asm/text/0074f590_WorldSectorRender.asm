.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorldBoundingSphere:near
extern _RpWorldSectorRender:near
extern _RwEngineInstance:byte
extern _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere:near
public _WorldSectorRender
public loc_74f5af
public loc_74f5eb
public loc_74f5f9
public loc_74f600
.text segment byte public use32 'CODE'
_WorldSectorRender:
push ebx
mov ebx, dword ptr [esp + 8]
push ebp
push edi
push ebx
call near ptr _RpWorldSectorRender
add esp, 4
test eax, eax
je short loc_74f600
mov edi, dword ptr [ebx + 038h]
lea ebp, [ebx + 038h]
cmp edi, ebp
je short loc_74f600
push esi
loc_74f5af:
mov esi, dword ptr [edi + 8]
test byte ptr [esi + 2], 4
je short loc_74f5f9
mov ecx, dword ptr ds:[_RwEngineInstance]
mov ax, word ptr [esi + 060h]
cmp ax, word ptr [ecx + 8]
je short loc_74f5f9
push esi
call near ptr _RpAtomicGetWorldBoundingSphere
mov edx, dword ptr ds:[_RwEngineInstance]
push eax
mov eax, dword ptr [edx]
push eax
call near ptr _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere
add esp, 0Ch
test eax, eax
je short loc_74f5eb
push esi
call dword ptr [esi + 048h]
add esp, 4
loc_74f5eb:
mov ecx, dword ptr ds:[_RwEngineInstance]
mov dx, word ptr [ecx + 8]
mov word ptr [esi + 060h], dx
loc_74f5f9:
mov edi, dword ptr [edi]
cmp edi, ebp
jne short loc_74f5af
pop esi
loc_74f600:
pop edi
mov eax, ebx
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
