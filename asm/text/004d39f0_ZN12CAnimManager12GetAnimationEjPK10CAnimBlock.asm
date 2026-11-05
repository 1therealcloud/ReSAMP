.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimationsE:byte
public _ZN12CAnimManager12GetAnimationEjPK10CAnimBlock
public loc_4d3a10
public loc_4d3a1c
public loc_4d3a1e
.text segment byte public use32 'CODE'
_ZN12CAnimManager12GetAnimationEjPK10CAnimBlock:
mov edx, dword ptr [esp + 8]
mov eax, dword ptr [edx + 014h]
mov edx, dword ptr [edx + 018h]
push esi
lea eax, [eax + eax*2]
xor ecx, ecx
test edx, edx
lea eax, [eax*8 + _ZN12CAnimManager14ms_aAnimationsE]
jle short loc_4d3a1c
mov esi, dword ptr [esp + 8]
nop
loc_4d3a10:
cmp dword ptr [eax], esi
je short loc_4d3a1e
add eax, 018h
inc ecx
cmp ecx, edx
jl short loc_4d3a10
loc_4d3a1c:
xor eax, eax
loc_4d3a1e:
pop esi
ret
.text ends
end
