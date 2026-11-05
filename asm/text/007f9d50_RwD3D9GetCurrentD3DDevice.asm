.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern LightsCache:byte
extern MaxNumLights:byte
extern _IdentityMatrix:byte
extern _RwEngineInstance:byte
extern _RwFreeListPurge:near
extern __RwD3DDevice:byte
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastIndexBufferUsed:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern __rwFreeListCreate:near
extern unk_c97bd8:byte
extern unk_c97bdc:byte
extern unk_c97be0:byte
extern unk_c97c68:byte
extern unk_c97c70:byte
extern unk_c98070:byte
extern unk_c98080:byte
extern unk_c9808c:byte
extern unk_c98090:byte
extern unk_c98094:byte
extern unk_c98098:byte
extern unk_c9809c:byte
public _RwD3D9GetCurrentD3DDevice
public loc_7f9d90
public loc_7f9dbe
public loc_7f9de5
public loc_7f9dfb
public loc_7f9e21
public loc_7f9e75
.text segment byte public use32 'CODE'
_RwD3D9GetCurrentD3DDevice:
xor eax, eax
push ebx
mov dword ptr ds:[unk_c98090], eax
xor ebx, ebx
mov dword ptr ds:[unk_c98094], eax
or ecx, 0FFFFFFFFh
mov dword ptr ds:[unk_c98098], eax
mov dword ptr ds:[unk_c9808c], ebx
mov dword ptr ds:[unk_c9809c], eax
mov dword ptr ds:[__rwD3D9LastFVFUsed], ecx
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], ecx
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], ecx
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], ecx
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], ecx
loc_7f9d90:
mov dword ptr [eax + unk_c97bd8], ecx
mov dword ptr [eax + unk_c97bdc], ebx
mov dword ptr [eax + unk_c97be0], ebx
add eax, 010h
cmp eax, 040h
jb short loc_7f9d90
mov ecx, dword ptr ds:[unk_c98080]
push esi
cmp ecx, ebx
push edi
mov dword ptr ds:[unk_c97c68], ebx
je short loc_7f9dfb
xor esi, esi
loc_7f9dbe:
mov eax, dword ptr [esi + unk_c97c70]
cmp eax, ebx
je short loc_7f9de5
push eax
push ecx
mov ecx, dword ptr ds:[_RwEngineInstance]
call dword ptr [ecx + 0148h]
mov ecx, dword ptr ds:[unk_c98080]
add esp, 8
mov dword ptr [esi + unk_c97c70], ebx
loc_7f9de5:
add esi, 4
cmp esi, 0410h
jb short loc_7f9dbe
push ecx
call near ptr _RwFreeListPurge
add esp, 4
jmp short loc_7f9e21
loc_7f9dfb:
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
loc_7f9e21:
mov edx, dword ptr ds:[unk_c98080]
mov eax, dword ptr ds:[_RwEngineInstance]
push 030411h
push edx
call dword ptr [eax + 0144h]
mov ecx, 010h
mov esi, offset _IdentityMatrix
mov edi, eax
mov dword ptr ds:[unk_c98070], eax
add esp, 8
rep movsd
mov eax, dword ptr ds:[LightsCache]
pop edi
cmp eax, ebx
mov dword ptr ds:[MaxNumLights], ebx
pop esi
je short loc_7f9e75
mov ecx, dword ptr ds:[_RwEngineInstance]
push eax
call dword ptr [ecx + 0138h]
add esp, 4
mov dword ptr ds:[LightsCache], ebx
loc_7f9e75:
mov eax, dword ptr ds:[__RwD3DDevice]
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
