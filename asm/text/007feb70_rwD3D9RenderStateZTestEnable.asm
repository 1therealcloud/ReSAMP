.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c98b40:byte
extern unk_c99208:byte
extern unk_c9920c:byte
extern unk_c99288:byte
extern unk_c9928c:byte
extern unk_c9a4c0:byte
extern unk_c9a4c4:byte
extern unk_c9a5ec:byte
public _rwD3D9RenderStateZTestEnable
public loc_7febc0
public loc_7febf1
public loc_7febf7
public loc_7fec35
public loc_7fec66
public loc_7fec6c
.text segment byte public use32 'CODE'
_rwD3D9RenderStateZTestEnable:
mov eax, dword ptr [esp + 4]
xor ecx, ecx
cmp eax, ecx
mov eax, dword ptr ds:[unk_c9a4c4]
je short loc_7febf7
cmp eax, ecx
mov eax, 1
jne near ptr loc_7fec6c
cmp dword ptr ds:[unk_c9a4c0], ecx
jne short loc_7febc0
mov edx, dword ptr ds:[unk_c9920c]
mov dword ptr ds:[unk_c99208], eax
cmp edx, ecx
jne short loc_7febc0
mov edx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9920c], eax
mov dword ptr [edx*4 + unk_c98b40], 7
inc edx
mov dword ptr ds:[unk_c9a5ec], edx
loc_7febc0:
mov edx, dword ptr ds:[unk_c9928c]
mov dword ptr ds:[unk_c99288], 4
cmp edx, ecx
jne short loc_7febf1
mov ecx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9928c], eax
mov dword ptr [ecx*4 + unk_c98b40], 017h
inc ecx
mov dword ptr ds:[unk_c9a5ec], ecx
loc_7febf1:
mov dword ptr ds:[unk_c9a4c4], eax
ret
loc_7febf7:
cmp eax, ecx
mov eax, 1
je short loc_7fec6c
cmp dword ptr ds:[unk_c9a4c0], ecx
jne short loc_7fec35
mov edx, dword ptr ds:[unk_c9920c]
mov dword ptr ds:[unk_c99208], ecx
cmp edx, ecx
jne short loc_7fec35
mov edx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9920c], eax
mov dword ptr [edx*4 + unk_c98b40], 7
inc edx
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fec35:
mov edx, dword ptr ds:[unk_c9928c]
mov dword ptr ds:[unk_c99288], 8
cmp edx, ecx
jne short loc_7fec66
mov edx, dword ptr ds:[unk_c9a5ec]
mov dword ptr ds:[unk_c9928c], eax
mov dword ptr [edx*4 + unk_c98b40], 017h
inc edx
mov dword ptr ds:[unk_c9a5ec], edx
loc_7fec66:
mov dword ptr ds:[unk_c9a4c4], ecx
loc_7fec6c:
ret
db 090h,090h,090h
.text ends
end
