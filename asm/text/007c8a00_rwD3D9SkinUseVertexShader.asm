.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c978a8:byte
extern unk_c978e0:byte
extern unk_c978e4:byte
extern unk_c978e8:byte
public __rwD3D9SkinUseVertexShader
public loc_7c8a39
.text segment byte public use32 'CODE'
__rwD3D9SkinUseVertexShader:
mov eax, dword ptr ds:[unk_c978e0]
test eax, eax
je short loc_7c8a39
mov eax, dword ptr ds:[unk_c978e4]
test eax, eax
je short loc_7c8a39
mov eax, dword ptr [esp + 4]
mov edx, dword ptr ds:[unk_c978a8]
mov ecx, dword ptr [eax + 018h]
mov eax, dword ptr [edx + ecx*1]
test eax, eax
je short loc_7c8a39
mov eax, dword ptr [eax + 01Ch]
mov ecx, dword ptr ds:[unk_c978e8]
cmp eax, ecx
ja short loc_7c8a39
mov eax, 1
ret
loc_7c8a39:
xor eax, eax
ret
db 090h,090h,090h,090h
.text ends
end
