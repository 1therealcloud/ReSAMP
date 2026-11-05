.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98b40:byte
extern unk_c99208:byte
extern unk_c9920c:byte
extern unk_c99240:byte
extern unk_c99244:byte
extern unk_c9a4c0:byte
extern unk_c9a4c4:byte
extern unk_c9a5ec:byte
public _rwD3D9RenderStateZWriteEnable
public loc_7feac0
public loc_7feaec
public loc_7feaf2
public loc_7feb30
public loc_7feb5d
public loc_7feb63
.text segment byte public use32 'CODE'
_rwD3D9RenderStateZWriteEnable:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
cmp eax, ecx
mov eax, dword ptr ds:[unk_c9a4c0]
je short loc_7feaf2
cmp eax, ecx
mov eax, 1
jne near ptr loc_7feb63
cmp dword ptr ds:[unk_c9a4c4], ecx
jne short loc_7feac0
mov edx, dword ptr ds:[unk_c9920c]
mov dword ptr ds:[unk_c99208], eax
cmp edx, ecx
jne short loc_7feac0
mov edx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9920c], eax
mov dword ptr [edx*4 + unk_c98b40], 7
inc edx
mov dword ptr ds:[unk_c9a5ec], edx
loc_7feac0:
mov edx, dword ptr ds:[unk_c99244]
mov dword ptr ds:[unk_c99240], eax
cmp edx, ecx
jne short loc_7feaec
mov ecx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99244], eax
mov dword ptr [ecx*4 + unk_c98b40], 0Eh
inc ecx
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7feaec:
mov dword ptr ds:[unk_c9a4c0], eax
ret
loc_7feaf2:
cmp eax, ecx
mov eax, 1
je short loc_7feb63
cmp dword ptr ds:[unk_c9a4c4], ecx
jne short loc_7feb30
mov edx, dword ptr ds:[unk_c9920c]
mov dword ptr ds:[unk_c99208], ecx
cmp edx, ecx
jne short loc_7feb30
mov edx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9920c], eax
mov dword ptr [edx*4 + unk_c98b40], 7
inc edx
mov dword ptr ds:[unk_c9a5ec], edx
loc_7feb30:
mov edx, dword ptr ds:[unk_c99244]
mov dword ptr ds:[unk_c99240], ecx
cmp edx, ecx
jne short loc_7feb5d
mov edx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c99244], eax
mov dword ptr [edx*4 + unk_c98b40], 0Eh
inc edx
mov dword ptr ds:[unk_c9a5ec], edx
loc_7feb5d:
mov dword ptr ds:[unk_c9a4c0], ecx
loc_7feb63:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
