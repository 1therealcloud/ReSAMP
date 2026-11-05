.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c97c58:byte
extern unk_c97c60:byte
public _RwD3D9DeleteVertexDeclaration
public loc_7fac2a
public loc_7fac39
public loc_7fac59
.text segment byte public use32 'CODE'
_RwD3D9DeleteVertexDeclaration:
mov edx, dword ptr ds:[unk_c97c58]
xor eax, eax
push esi
test edx, edx
push edi
jbe short loc_7fac59
mov edi, dword ptr ds:[unk_c97c60]
mov esi, dword ptr [esp + 0Ch]
mov ecx, edi
loc_7fac2a:
cmp dword ptr [ecx], esi
je short loc_7fac39
inc eax
add ecx, 0Ch
cmp eax, edx
jb short loc_7fac2a
pop edi
pop esi
ret
loc_7fac39:
lea esi, [eax + eax*2]
shl esi, 2
mov eax, dword ptr [esi + edi*1]
push eax
mov ecx, dword ptr [eax]
call dword ptr [ecx + 8]
test eax, eax
ja short loc_7fac59
mov edx, dword ptr ds:[unk_c97c60]
mov dword ptr [esi + edx*1], 0
loc_7fac59:
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
