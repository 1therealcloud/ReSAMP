.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _ZN12CAnimManager18GetFirstAssocGroupEPKc:near
extern _ifpFilesAllocated:byte
extern strncpy:near
public _ZN12CAnimManager17RegisterAnimBlockEPKc
public loc_4d3e97
.text segment byte public use32 'CODE'
_ZN12CAnimManager17RegisterAnimBlockEPKc:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push edi
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
mov esi, eax
add esp, 4
test esi, esi
jne short loc_4d3e97
mov eax, dword ptr ds:[_ifpFilesAllocated]
mov esi, eax
shl esi, 5
push 010h
add esi, offset _ZN12CAnimManager14ms_aAnimBlocksE
inc eax
push edi
push esi
mov dword ptr ds:[_ifpFilesAllocated], eax
call near ptr strncpy
push esi
mov dword ptr [esi + 018h], 0
call near ptr _ZN12CAnimManager18GetFirstAssocGroupEPKc
add esp, 010h
mov dword ptr [esi + 01Ch], eax
loc_4d3e97:
mov eax, esi
sub eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
pop edi
sar eax, 5
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
