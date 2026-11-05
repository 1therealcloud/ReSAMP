.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __RwD3DDevice:byte
extern unk_c98948:byte
extern unk_c9a518:byte
public _rwD3D9RenderStateBorderColor
public loc_7fecec
.text segment byte public use32 'CODE'
_rwD3D9RenderStateBorderColor:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr ds:[unk_c9a518]
cmp eax, ecx
je short loc_7fecec
mov ecx, dword ptr ds:[__RwD3DDevice]
push eax
mov dword ptr ds:[unk_c9a518], eax
mov dword ptr ds:[unk_c98948], eax
mov edx, dword ptr [ecx]
push 4
push 0
push ecx
call dword ptr [edx + 0114h]
loc_7fecec:
mov eax, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
