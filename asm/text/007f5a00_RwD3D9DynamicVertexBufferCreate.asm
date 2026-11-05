.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwEngineInstance:byte
extern __RwD3DDevice:byte
extern unk_c97b8c:byte
extern unk_c97b90:byte
extern unk_c9bf1c:byte
public _RwD3D9DynamicVertexBufferCreate
public loc_7f5a12
public loc_7f5a2a
public loc_7f5a2c
public loc_7f5a48
public loc_7f5a64
public loc_7f5a8f
public loc_7f5ac2
.text segment byte public use32 'CODE'
_RwD3D9DynamicVertexBufferCreate:
mov eax, dword ptr ds:[unk_c97b8c]
push ebx
mov ebx, dword ptr [esp + 8]
push esi
xor esi, esi
push edi
test eax, eax
je short loc_7f5a64
loc_7f5a12:
mov ecx, dword ptr [eax + 4]
mov edx, dword ptr [eax + 010h]
test ecx, ecx
jne short loc_7f5a2c
mov ecx, dword ptr [eax]
cmp ecx, ebx
je short loc_7f5a48
test esi, esi
je short loc_7f5a2a
cmp dword ptr [esi], ecx
jae short loc_7f5a2c
loc_7f5a2a:
mov esi, eax
loc_7f5a2c:
test edx, edx
mov eax, edx
jne short loc_7f5a12
test esi, esi
je short loc_7f5a64
mov eax, dword ptr [esi + 8]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 8]
mov dword ptr [esi + 8], 0
jmp short loc_7f5a8f
loc_7f5a48:
mov ecx, dword ptr [esp + 014h]
mov edx, dword ptr [eax + 8]
mov dword ptr [eax + 4], 1
pop edi
mov dword ptr [ecx], edx
mov dword ptr [eax + 0Ch], ecx
pop esi
mov eax, 1
pop ebx
ret
loc_7f5a64:
mov edx, dword ptr ds:[unk_c97b90]
mov eax, dword ptr ds:[_RwEngineInstance]
push 040411h
push edx
call dword ptr [eax + 0144h]
mov ecx, dword ptr ds:[unk_c97b8c]
mov esi, eax
add esp, 8
mov dword ptr [esi + 010h], ecx
mov dword ptr ds:[unk_c97b8c], esi
loc_7f5a8f:
mov eax, dword ptr ds:[unk_c9bf1c]
mov edi, dword ptr [esp + 014h]
mov ecx, dword ptr ds:[__RwD3DDevice]
push 0
not eax
mov edx, dword ptr [ecx]
push edi
shr eax, 0Fh
and eax, 2
push eax
push 0
push 0208h
push ebx
push ecx
call dword ptr [edx + 068h]
test eax, eax
je short loc_7f5ac2
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_7f5ac2:
mov dword ptr [esi], ebx
mov dword ptr [esi + 4], 1
mov eax, dword ptr [edi]
mov dword ptr [esi + 0Ch], edi
mov dword ptr [esi + 8], eax
pop edi
pop esi
mov eax, 1
pop ebx
ret
db 090h,090h,090h,090h
.text ends
end
