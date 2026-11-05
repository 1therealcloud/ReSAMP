.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98b40:byte
extern unk_c99248:byte
extern unk_c9924c:byte
extern unk_c992a8:byte
extern unk_c992ac:byte
extern unk_c9a4e8:byte
extern unk_c9a4ec:byte
extern unk_c9a5d4:byte
extern unk_c9a5ec:byte
public __rwD3D9RenderStateVertexAlphaEnable
public loc_7fe0fc
public loc_7fe116
public loc_7fe157
public loc_7fe165
public loc_7fe18a
.text segment byte public use32 'CODE'
__rwD3D9RenderStateVertexAlphaEnable:
mov ecx, dword ptr [esp + 4]
xor edx, edx
cmp ecx, edx
mov ecx, dword ptr ds:[unk_c9a4e8]
mov eax, 1
je short loc_7fe116
cmp ecx, edx
jne near ptr loc_7fe18a
mov ecx, dword ptr ds:[unk_c9a4ec]
mov dword ptr ds:[unk_c9a4e8], eax
cmp ecx, edx
jne near ptr loc_7fe18a
mov ecx, dword ptr ds:[unk_c992ac]
mov dword ptr ds:[unk_c992a8], eax
cmp ecx, edx
jne short loc_7fe0fc
mov ecx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992ac], eax
mov dword ptr [ecx*4 + unk_c98b40], 01Bh
inc ecx
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fe0fc:
mov ecx, dword ptr ds:[unk_c9a5d4]
push esi
mov esi, dword ptr ds:[unk_c99248]
cmp esi, ecx
pop esi
je short loc_7fe18a
mov dword ptr ds:[unk_c99248], ecx
jmp short loc_7fe165
loc_7fe116:
cmp ecx, edx
je short loc_7fe18a
mov ecx, dword ptr ds:[unk_c9a4ec]
mov dword ptr ds:[unk_c9a4e8], edx
cmp ecx, edx
jne short loc_7fe18a
mov ecx, dword ptr ds:[unk_c992ac]
mov dword ptr ds:[unk_c992a8], edx
cmp ecx, edx
jne short loc_7fe157
mov ecx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c992ac], eax
mov dword ptr [ecx*4 + unk_c98b40], 01Bh
inc ecx
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fe157:
cmp dword ptr ds:[unk_c99248], edx
je short loc_7fe18a
mov dword ptr ds:[unk_c99248], edx
loc_7fe165:
cmp dword ptr ds:[unk_c9924c], edx
jne short loc_7fe18a
mov ecx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9924c], eax
mov dword ptr [ecx*4 + unk_c98b40], 0Fh
inc ecx
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7fe18a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
