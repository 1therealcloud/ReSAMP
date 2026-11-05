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
public __rwD3D9DrawPrimitiveUP
public loc_7fa2ac
public loc_7fa2d0
public loc_7fa2ed
.text segment byte public use32 'CODE'
__rwD3D9DrawPrimitiveUP:
mov eax, dword ptr ds:[unk_c97bd8]
push esi
xor esi, esi
cmp eax, esi
jne short loc_7fa2ac
cmp dword ptr ds:[unk_c97bdc], esi
jne short loc_7fa2ac
cmp dword ptr ds:[unk_c97be0], esi
je short loc_7fa2d0
loc_7fa2ac:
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
loc_7fa2d0:
cmp dword ptr ds:[__rwD3D9LastIndexBufferUsed], esi
je short loc_7fa2ed
mov eax, dword ptr ds:[__RwD3DDevice]
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], esi
push esi
push eax
mov edx, dword ptr [eax]
call dword ptr [edx + 01A0h]
loc_7fa2ed:
call near ptr __rwD3D9RenderStateFlushCache
mov edx, dword ptr [esp + 014h]
mov eax, dword ptr ds:[__RwD3DDevice]
push edx
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [eax]
push edx
mov edx, dword ptr [esp + 014h]
push edx
mov edx, dword ptr [esp + 014h]
push edx
push eax
call dword ptr [ecx + 014Ch]
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
