.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9DynamicVertexBufferManagerCreate:near
extern __RwD3DDevice:byte
extern unk_c97b8c:byte
extern unk_c9bf1c:byte
public __rwD3D9DynamicVertexBufferRestore
public loc_7f58ed
public loc_7f591f
public loc_7f5929
public loc_7f5931
.text segment byte public use32 'CODE'
__rwD3D9DynamicVertexBufferRestore:
mov ecx, dword ptr ds:[unk_c9bf1c]
push ebx
xor eax, eax
push esi
test ecx, 010000h
push edi
je short loc_7f5929
mov esi, dword ptr ds:[unk_c97b8c]
test esi, esi
je short loc_7f5929
loc_7f58ed:
mov ecx, dword ptr [esi + 8]
mov ebx, dword ptr [esi + 010h]
lea edi, [esi + 8]
test ecx, ecx
jne short loc_7f591f
mov eax, dword ptr ds:[__RwD3DDevice]
mov edx, dword ptr [esi]
push 0
push edi
mov ecx, dword ptr [eax]
push 0
push 0
push 0208h
push edx
push eax
call dword ptr [ecx + 068h]
mov esi, dword ptr [esi + 0Ch]
test esi, esi
je short loc_7f591f
mov ecx, dword ptr [edi]
mov dword ptr [esi], ecx
loc_7f591f:
test eax, eax
jl short loc_7f5931
test ebx, ebx
mov esi, ebx
jne short loc_7f58ed
loc_7f5929:
pop edi
pop esi
pop ebx
jmp near ptr _D3D9DynamicVertexBufferManagerCreate
loc_7f5931:
pop edi
pop esi
xor eax, eax
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
