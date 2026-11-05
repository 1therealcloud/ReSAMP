.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DynamicVertexBufferCreate:near
extern unk_c97b8c:byte
extern unk_c97b94:byte
extern unk_c97b98:byte
extern unk_c97ba8:byte
extern unk_c97bb8:byte
extern unk_c9bf1c:byte
public _RwD3D9DynamicVertexBufferLock
public loc_7f5b55
public loc_7f5b7f
public loc_7f5b87
public loc_7f5b94
public loc_7f5ba8
public loc_7f5bac
public loc_7f5bc7
public loc_7f5bd5
public loc_7f5be1
public loc_7f5bff
public loc_7f5c33
public loc_7f5c63
.text segment byte public use32 'CODE'
_RwD3D9DynamicVertexBufferLock:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr ds:[unk_c9bf1c]
push ebx
push ebp
mov ebp, dword ptr ds:[unk_c97b94]
push esi
push edi
mov edi, ecx
imul edi, dword ptr [esp + 018h]
test eax, 010000h
je short loc_7f5ba8
mov eax, dword ptr [ebp*4 + unk_c97b98]
xor edx, edx
lea eax, [eax + ecx*1 - 1]
div ecx
mov esi, eax
mov eax, dword ptr [ebp*4 + unk_c97ba8]
imul esi, ecx
lea ebx, [esi + edi*1]
cmp ebx, eax
jbe short loc_7f5bac
xor ecx, ecx
loc_7f5b55:
cmp ecx, ebp
je short loc_7f5b7f
mov edx, dword ptr [ecx*4 + unk_c97b98]
mov ebx, dword ptr [esp + 014h]
lea eax, [edx + ebx*1 - 1]
xor edx, edx
div ebx
mov esi, eax
mov eax, dword ptr [ecx*4 + unk_c97ba8]
imul esi, ebx
lea ebx, [esi + edi*1]
cmp ebx, eax
jbe short loc_7f5b87
loc_7f5b7f:
inc ecx
cmp ecx, 4
jb short loc_7f5b55
jmp short loc_7f5b94
loc_7f5b87:
mov ebp, ecx
cmp ecx, 4
mov dword ptr ds:[unk_c97b94], ebp
jb short loc_7f5bac
loc_7f5b94:
inc ebp
cmp ebp, 4
mov dword ptr ds:[unk_c97b94], ebp
jb short loc_7f5ba8
xor ebp, ebp
mov dword ptr ds:[unk_c97b94], ebp
loc_7f5ba8:
xor esi, esi
mov ebx, edi
loc_7f5bac:
cmp edi, dword ptr [ebp*4 + unk_c97ba8]
jbe short loc_7f5bff
mov eax, dword ptr ds:[unk_c97b8c]
mov ecx, dword ptr [ebp*4 + unk_c97bb8]
xor edx, edx
cmp eax, edx
je short loc_7f5be1
loc_7f5bc7:
cmp dword ptr [eax + 8], ecx
je short loc_7f5bd5
mov eax, dword ptr [eax + 010h]
cmp eax, edx
jne short loc_7f5bc7
jmp short loc_7f5be1
loc_7f5bd5:
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 0Ch], edx
mov ebp, dword ptr ds:[unk_c97b94]
loc_7f5be1:
lea eax, [ebp*4 + unk_c97bb8]
mov dword ptr [ebp*4 + unk_c97ba8], edi
push eax
push edi
call near ptr _RwD3D9DynamicVertexBufferCreate
mov ebp, dword ptr ds:[unk_c97b94]
add esp, 8
loc_7f5bff:
mov ebp, dword ptr [ebp*4 + unk_c97bb8]
test esi, esi
jne short loc_7f5c33
mov edx, dword ptr [esp + 020h]
mov ecx, dword ptr [ebp]
push 02800h
push edx
push edi
push esi
push ebp
call dword ptr [ecx + 02Ch]
mov edx, dword ptr [esp + 024h]
mov ecx, eax
mov eax, dword ptr ds:[unk_c97b94]
mov dword ptr [eax*4 + unk_c97b98], edi
mov dword ptr [edx], esi
jmp short loc_7f5c63
loc_7f5c33:
mov ecx, dword ptr [esp + 020h]
mov eax, dword ptr [ebp]
push 01800h
push ecx
push edi
push esi
push ebp
call dword ptr [eax + 02Ch]
mov edx, dword ptr ds:[unk_c97b94]
mov ecx, eax
mov eax, esi
mov dword ptr [edx*4 + unk_c97b98], ebx
xor edx, edx
div dword ptr [esp + 014h]
mov edx, dword ptr [esp + 024h]
mov dword ptr [edx], eax
loc_7f5c63:
mov eax, dword ptr ds:[unk_c97b94]
pop edi
pop esi
pop ebp
mov edx, dword ptr [eax*4 + unk_c97bb8]
mov eax, dword ptr [esp + 010h]
pop ebx
mov dword ptr [eax], edx
xor eax, eax
test ecx, ecx
setge al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
