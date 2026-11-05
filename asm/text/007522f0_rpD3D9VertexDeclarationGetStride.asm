.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _D3D9VertexTypeSize:byte
public __rpD3D9VertexDeclarationGetStride
public loc_752302
public loc_75231c
.text segment byte public use32 'CODE'
__rpD3D9VertexDeclarationGetStride:
mov ecx, dword ptr [esp + 4]
xor eax, eax
lea edx, [ecx + 4]
mov cl, byte ptr [ecx + 4]
cmp cl, 011h
jae short loc_75231c
push esi
loc_752302:
and ecx, 0FFh
add edx, 8
mov esi, dword ptr [ecx*4 + _D3D9VertexTypeSize]
mov cl, byte ptr [edx]
add eax, esi
cmp cl, 011h
jb short loc_752302
pop esi
loc_75231c:
ret
db 090h,090h,090h
.text ends
end
