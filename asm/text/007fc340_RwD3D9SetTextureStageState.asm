.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c980f8:byte
extern unk_c980fc:byte
extern unk_c99c80:byte
extern unk_c99c84:byte
extern unk_c9a5f0:byte
public _RwD3D9SetTextureStageState
public loc_7fc398
.text segment byte public use32 'CODE'
_RwD3D9SetTextureStageState:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
mov eax, ecx
push esi
shl eax, 5
mov esi, edx
add esi, eax
mov eax, ecx
add eax, esi
mov esi, dword ptr [esp + 010h]
shl eax, 3
cmp dword ptr [eax + unk_c980f8], esi
je short loc_7fc398
mov dword ptr [eax + unk_c980f8], esi
mov esi, dword ptr [eax + unk_c980fc]
test esi, esi
jne short loc_7fc398
mov dword ptr [eax + unk_c980fc], 1
mov eax, dword ptr ds:[unk_c9a5f0]
mov dword ptr [eax*8 + unk_c99c80], ecx
mov dword ptr [eax*8 + unk_c99c84], edx
inc eax
mov dword ptr ds:[unk_c9a5f0], eax
loc_7fc398:
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
