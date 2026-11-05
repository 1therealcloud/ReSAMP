.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___crtInitCritSecAndSpinCount:near
extern __locktable:byte
extern unk_8e31c4:byte
extern unk_c9ac78:byte
public __mtinitlocks
public loc_82ac7d
public loc_82aca5
public loc_82acae
public loc_82acb1
.text segment byte public use32 'CODE'
__mtinitlocks:
push esi
push edi
xor esi, esi
mov edi, offset unk_c9ac78
loc_82ac7d:
cmp dword ptr [esi*8 + unk_8e31c4], 1
jne short loc_82aca5
lea eax, [esi*8 + __locktable]
mov dword ptr [eax], edi
push 0FA0h
push dword ptr [eax]
add edi, 018h
call near ptr ___crtInitCritSecAndSpinCount
test eax, eax
pop ecx
pop ecx
je short loc_82acb1
loc_82aca5:
inc esi
cmp esi, 024h
jl short loc_82ac7d
xor eax, eax
inc eax
loc_82acae:
pop edi
pop esi
ret
loc_82acb1:
and dword ptr [esi*8 + __locktable], 0
xor eax, eax
jmp short loc_82acae
.text ends
end
