.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97b8c:byte
public _RwD3D9DynamicVertexBufferDestroy
public loc_7f5aef
public loc_7f5afc
public loc_7f5b02
.text segment byte public use32 'CODE'
_RwD3D9DynamicVertexBufferDestroy:
mov eax, dword ptr ds:[unk_c97b8c]
xor edx, edx
cmp eax, edx
je short loc_7f5b02
mov ecx, dword ptr [esp + 4]
loc_7f5aef:
cmp dword ptr [eax + 8], ecx
je short loc_7f5afc
mov eax, dword ptr [eax + 010h]
cmp eax, edx
jne short loc_7f5aef
ret
loc_7f5afc:
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 0Ch], edx
loc_7f5b02:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
