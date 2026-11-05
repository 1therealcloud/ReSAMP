.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RwD3D9DeleteVertexShader:near
extern unk_c926f8:byte
extern unk_c926fc:byte
extern unk_c92700:byte
extern unk_c92704:byte
extern unk_c92708:byte
extern unk_c94bf8:byte
extern unk_c94bfc:byte
public __rpD3D9VertexShaderCachePurge
public loc_75ee72
public loc_75ee87
public loc_75ee95
.text segment byte public use32 'CODE'
__rpD3D9VertexShaderCachePurge:
mov eax, dword ptr ds:[unk_c94bf8]
push edi
xor edi, edi
test eax, eax
jle short loc_75ee95
push esi
mov esi, offset unk_c92700
loc_75ee72:
mov eax, dword ptr [esi]
test eax, eax
je short loc_75ee87
push eax
call near ptr _RwD3D9DeleteVertexShader
add esp, 4
mov dword ptr [esi], 0
loc_75ee87:
mov eax, dword ptr ds:[unk_c94bf8]
inc edi
add esi, 014h
cmp edi, eax
jl short loc_75ee72
pop esi
loc_75ee95:
or eax, 0FFFFFFFFh
mov dword ptr ds:[unk_c94bf8], 0
mov dword ptr ds:[unk_c926f8], eax
mov dword ptr ds:[unk_c94bfc], offset unk_c926f8
mov dword ptr ds:[unk_c926fc], eax
pop edi
mov dword ptr ds:[unk_c92700], eax
mov dword ptr ds:[unk_c92704], eax
mov dword ptr ds:[unk_c92708], eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
