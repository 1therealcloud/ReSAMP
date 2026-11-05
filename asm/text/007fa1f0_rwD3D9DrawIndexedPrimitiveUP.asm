.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern __rwD3D9LastIndexBufferUsed:byte
extern __rwD3D9RenderStateFlushCache:near
extern unk_c97bd8:byte
extern unk_c97bdc:byte
extern unk_c97be0:byte
public __rwD3D9DrawIndexedPrimitiveUP
public loc_7fa20c
public loc_7fa230
public loc_7fa24d
.text segment byte public use32 'CODE'
__rwD3D9DrawIndexedPrimitiveUP:
mov eax, dword ptr ds:[unk_c97bd8]
push esi
xor esi, esi
cmp eax, esi
jne short loc_7fa20c
cmp dword ptr ds:[unk_c97bdc], esi
jne short loc_7fa20c
cmp dword ptr ds:[unk_c97be0], esi
je short loc_7fa230
loc_7fa20c:
mov eax, dword ptr ds:[__RwD3DDevice]
push esi
push esi
mov dword ptr ds:[unk_c97bd8], esi
mov dword ptr ds:[unk_c97bdc], esi
mov dword ptr ds:[unk_c97be0], esi
mov ecx, dword ptr [eax]
push esi
push esi
push eax
call dword ptr [ecx + 0190h]
loc_7fa230:
cmp dword ptr ds:[__rwD3D9LastIndexBufferUsed], esi
je short loc_7fa24d
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], esi
push esi
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 01A0h]
loc_7fa24d:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esp + 020h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 020h]
push edx
mov edx, dword ptr [esp + 020h]
push 065h
push edx
mov edx, dword ptr [esp + 024h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push edx
mov edx, dword ptr [esp + 024h]
push edx
push eax
call dword ptr [ecx + 0150h]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
