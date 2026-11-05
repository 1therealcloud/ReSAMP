.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager14ms_aAnimationsE:byte
extern _ZN12CAnimManager19ms_aAnimAssocGroupsE:byte
extern _ZN19CAnimBlendHierarchy8ShutdownEv:near
extern _animationStyleCount:byte
extern sub_4cdff0:near
public sub_4d3f40
public loc_4d3f60
public loc_4d3f71
public loc_4d3f7e
public loc_4d3f87
public loc_4d3fa3
.text segment byte public use32 'CODE'
sub_4d3f40:
mov eax, dword ptr ds:[_animationStyleCount]
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 010h]
shl esi, 5
xor ebx, ebx
add esi, offset _ZN12CAnimManager14ms_aAnimBlocksE
xor ebp, ebp
cmp eax, ebx
push edi
jle short loc_4d3f7e
xor edi, edi
loc_4d3f60:
mov eax, dword ptr ds:[_ZN12CAnimManager19ms_aAnimAssocGroupsE]
lea ecx, [edi + eax*1]
cmp dword ptr [ecx], esi
jne short loc_4d3f71
call near ptr sub_4cdff0
loc_4d3f71:
mov eax, dword ptr ds:[_animationStyleCount]
inc ebp
add edi, 014h
cmp ebp, eax
jl short loc_4d3f60
loc_4d3f7e:
mov eax, dword ptr [esi + 018h]
xor edi, edi
cmp eax, ebx
jle short loc_4d3fa3
loc_4d3f87:
mov eax, dword ptr [esi + 014h]
add eax, edi
lea ecx, [eax + eax*2]
lea ecx, [ecx*8 + _ZN12CAnimManager14ms_aAnimationsE]
call near ptr _ZN19CAnimBlendHierarchy8ShutdownEv
mov eax, dword ptr [esi + 018h]
inc edi
cmp edi, eax
jl short loc_4d3f87
loc_4d3fa3:
pop edi
mov byte ptr [esi + 010h], bl
mov word ptr [esi + 012h], bx
pop esi
pop ebp
pop ebx
ret
db 090h
.text ends
end
