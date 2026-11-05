.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorldBoundingSphere:near
extern _RwD3D9CameraIsBBoxFullyInsideFrustum:near
extern _RwD3D9CameraIsSphereFullyInsideFrustum:near
extern _RwD3D9SetRenderState:near
extern _RwEngineInstance:byte
public __rwD3D9EnableClippingIfNeeded
public loc_756db7
public loc_756dc8
.text segment byte public use32 'CODE'
__rwD3D9EnableClippingIfNeeded:
mov eax, dword ptr ds:[_RwEngineInstance]
push esi
mov esi, dword ptr [eax]
mov eax, dword ptr [esp + 0Ch]
cmp eax, 1
jne short loc_756db7
mov ecx, dword ptr [esp + 8]
push ecx
call near ptr _RpAtomicGetWorldBoundingSphere
push eax
push esi
call near ptr _RwD3D9CameraIsSphereFullyInsideFrustum
add esp, 0Ch
jmp short loc_756dc8
loc_756db7:
mov edx, dword ptr [esp + 8]
add edx, 060h
push edx
push esi
call near ptr _RwD3D9CameraIsBBoxFullyInsideFrustum
add esp, 8
loc_756dc8:
xor ecx, ecx
pop esi
test eax, eax
sete cl
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 4], 088h
jmp near ptr _RwD3D9SetRenderState
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
