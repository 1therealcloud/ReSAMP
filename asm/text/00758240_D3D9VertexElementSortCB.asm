.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _D3D9VertexElementSortCB
public loc_758266
.text segment byte public use32 'CODE'
_D3D9VertexElementSortCB:
mov ecx, dword ptr [esp + 4]
mov edx, dword ptr [esp + 8]
push esi
xor eax, eax
mov ax, word ptr [ecx]
xor esi, esi
mov si, word ptr [edx]
sub eax, esi
pop esi
jne short loc_758266
xor eax, eax
mov ax, word ptr [ecx + 2]
xor ecx, ecx
mov cx, word ptr [edx + 2]
sub eax, ecx
loc_758266:
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
