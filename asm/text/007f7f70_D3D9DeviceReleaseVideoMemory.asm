.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _IdentityMatrix:byte
extern _RwEngineInstance:byte
extern _RwFreeListPurge:near
extern _RwFreeListPurgeAllFreeLists:near
extern __RwD3DDevice:byte
extern __rwD3D9DynamicVertexBufferRelease:near
extern __rwD3D9Im2DRenderClose:near
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastIndexBufferUsed:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwFreeListCreate:near
extern __rxD3D9VideoMemoryRasterListRelease:near
extern sub_80dfb0:near
extern unk_c97bd8:byte
extern unk_c97bdc:byte
extern unk_c97be0:byte
extern unk_c97c2c:byte
extern unk_c97c30:byte
extern unk_c97c68:byte
extern unk_c97c70:byte
extern unk_c98070:byte
extern unk_c98080:byte
extern unk_c9808c:byte
extern unk_c98090:byte
public _D3D9DeviceReleaseVideoMemory
public loc_7f7f97
public loc_7f7fc4
public loc_7f7fea
public loc_7f8000
public loc_7f8026
public loc_7f8057
public loc_7f807e
public loc_7f80e8
public loc_7f80ed
public loc_7f810d
public loc_7f8139
.text segment byte public use32 'CODE'
_D3D9DeviceReleaseVideoMemory:
push ebx
or ecx, 0FFFFFFFFh
xor ebx, ebx
push esi
mov dword ptr ds:[__rwD3D9LastFVFUsed], ecx
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], ecx
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], ecx
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], ecx
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], ecx
xor eax, eax
loc_7f7f97:
mov dword ptr [eax + unk_c97bd8], ecx
mov dword ptr [eax + unk_c97bdc], ebx
mov dword ptr [eax + unk_c97be0], ebx
add eax, 010h
cmp eax, 040h
jb short loc_7f7f97
mov ecx, dword ptr ds:[unk_c98080]
push edi
cmp ecx, ebx
mov dword ptr ds:[unk_c97c68], ebx
je short loc_7f8000
xor esi, esi
loc_7f7fc4:
mov eax, dword ptr [esi + unk_c97c70]
cmp eax, ebx
je short loc_7f7fea
push eax
mov eax, dword ptr ds:[_RwEngineInstance]
push ecx
call dword ptr [eax + 0148h]
mov ecx, dword ptr ds:[unk_c98080]
add esp, 8
mov dword ptr [esi + unk_c97c70], ebx
loc_7f7fea:
add esi, 4
cmp esi, 0410h
jb short loc_7f7fc4
push ecx
call near ptr _RwFreeListPurge
add esp, 4
jmp short loc_7f8026
loc_7f8000:
push 030411h
push 010h
push 0Fh
push 040h
call near ptr __rwFreeListCreate
add esp, 010h
mov dword ptr ds:[unk_c98080], eax
mov ecx, 0104h
xor eax, eax
mov edi, offset unk_c97c70
rep stosd
loc_7f8026:
mov ecx, dword ptr ds:[unk_c98080]
mov edx, dword ptr ds:[_RwEngineInstance]
push 030411h
push ecx
call dword ptr [edx + 0144h]
mov ecx, 010h
mov esi, offset _IdentityMatrix
mov edi, eax
add esp, 8
mov dword ptr ds:[unk_c98070], eax
rep movsd
xor esi, esi
pop edi
loc_7f8057:
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push esi
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 0104h]
inc esi
cmp esi, 8
jb short loc_7f8057
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 01A0h]
xor esi, esi
loc_7f807e:
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push ebx
push ebx
mov ecx, dword ptr [eax]
push esi
push eax
call dword ptr [ecx + 0190h]
inc esi
cmp esi, 4
jb short loc_7f807e
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 01ACh]
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 015Ch]
mov eax, dword ptr ds:[__RwD3DDevice]
push ebx
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 0170h]
mov eax, dword ptr ds:[unk_c97c30]
mov ecx, dword ptr ds:[unk_c98090]
cmp ecx, eax
je short loc_7f80e8
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c98090], eax
push eax
push ebx
mov edx, dword ptr [ecx]
push ecx
call dword ptr [edx + 094h]
loc_7f80e8:
mov esi, 1
loc_7f80ed:
cmp dword ptr [esi*4 + unk_c98090], ebx
je short loc_7f810d
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr [esi*4 + unk_c98090], ebx
push ebx
push esi
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 094h]
loc_7f810d:
inc esi
cmp esi, 4
jb short loc_7f80ed
mov eax, dword ptr ds:[unk_c97c2c]
mov ecx, dword ptr ds:[unk_c9808c]
pop esi
cmp ecx, eax
pop ebx
je short loc_7f8139
mov ecx, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[unk_c9808c], eax
push eax
push ecx
mov edx, dword ptr [ecx]
call dword ptr [edx + 09Ch]
loc_7f8139:
call near ptr __rwD3D9Im2DRenderClose
call near ptr sub_80dfb0
call near ptr __rwD3D9DynamicVertexBufferRelease
call near ptr __rxD3D9VideoMemoryRasterListRelease
call near ptr _RwFreeListPurgeAllFreeLists
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
