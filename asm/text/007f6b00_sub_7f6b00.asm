.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __rwD3D9LastFVFUsed:byte
extern __rwD3D9LastIndexBufferUsed:byte
extern __rwD3D9LastPixelShaderUsed:byte
extern __rwD3D9LastVertexDeclarationUsed:byte
extern __rwD3D9LastVertexShaderUsed:byte
extern unk_c97bd8:byte
extern unk_c97bdc:byte
extern unk_c97be0:byte
public sub_7f6b00
public loc_7f6b25
.text segment byte public use32 'CODE'
sub_7f6b00:
or ecx, 0FFFFFFFFh
xor edx, edx
mov dword ptr ds:[__rwD3D9LastFVFUsed], ecx
mov dword ptr ds:[__rwD3D9LastVertexDeclarationUsed], ecx
mov dword ptr ds:[__rwD3D9LastVertexShaderUsed], ecx
mov dword ptr ds:[__rwD3D9LastPixelShaderUsed], ecx
mov dword ptr ds:[__rwD3D9LastIndexBufferUsed], ecx
xor eax, eax
loc_7f6b25:
mov dword ptr [eax + unk_c97bd8], ecx
mov dword ptr [eax + unk_c97bdc], edx
mov dword ptr [eax + unk_c97be0], edx
add eax, 010h
cmp eax, 040h
jb short loc_7f6b25
ret
.text ends
end
