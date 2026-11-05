.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9Transform:byte
extern unk_8d7394:byte
extern unk_8d7398:byte
extern unk_8d73a0:byte
extern unk_8d73a4:byte
extern unk_8d73a8:byte
extern unk_8d73b0:byte
extern unk_8d73b4:byte
extern unk_8d73b8:byte
extern unk_8d73c0:byte
extern unk_8d73c4:byte
extern unk_8d73c8:byte
extern unk_c94c70:byte
extern unk_c94c74:byte
extern unk_c94c78:byte
extern unk_c94c7c:byte
public __rwD3D9VSSetActiveWorldMatrix
public loc_7646cb
.text segment byte public use32 'CODE'
__rwD3D9VSSetActiveWorldMatrix:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
xor ecx, ecx
cmp eax, ecx
mov dword ptr ds:[unk_c94c70], eax
je short loc_7646cb
mov edx, dword ptr [eax]
mov dword ptr ds:[_D3D9Transform], edx
mov edx, dword ptr [eax + 4]
mov dword ptr ds:[unk_8d7394], edx
mov edx, dword ptr [eax + 8]
mov dword ptr ds:[unk_8d7398], edx
mov edx, dword ptr [eax + 010h]
mov dword ptr ds:[unk_8d73a0], edx
mov edx, dword ptr [eax + 014h]
mov dword ptr ds:[unk_8d73a4], edx
mov edx, dword ptr [eax + 018h]
mov dword ptr ds:[unk_8d73a8], edx
mov edx, dword ptr [eax + 020h]
mov dword ptr ds:[unk_8d73b0], edx
mov edx, dword ptr [eax + 024h]
mov dword ptr ds:[unk_8d73b4], edx
mov edx, dword ptr [eax + 028h]
mov dword ptr ds:[unk_8d73b8], edx
mov edx, dword ptr [eax + 030h]
mov dword ptr ds:[unk_8d73c0], edx
mov edx, dword ptr [eax + 034h]
mov dword ptr ds:[unk_8d73c4], edx
mov eax, dword ptr [eax + 038h]
mov dword ptr ds:[unk_8d73c8], eax
loc_7646cb:
mov dword ptr ds:[unk_c94c74], ecx
mov dword ptr ds:[unk_c94c78], ecx
mov dword ptr ds:[unk_c94c7c], ecx
pop ebp
ret
db 090h
.text ends
end
