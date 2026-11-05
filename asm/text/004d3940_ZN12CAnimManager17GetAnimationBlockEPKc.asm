.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12CAnimManager14ms_aAnimBlocksE:byte
extern _ifpFilesAllocated:byte
extern strcasecmp:near
public _ZN12CAnimManager17GetAnimationBlockEPKc
public loc_4d3957
public loc_4d3972
public loc_4d3978
.text segment byte public use32 'CODE'
_ZN12CAnimManager17GetAnimationBlockEPKc:
mov eax, dword ptr ds:[_ifpFilesAllocated]
push ebx
push esi
xor esi, esi
test eax, eax
push edi
jle short loc_4d3972
mov ebx, dword ptr [esp + 010h]
mov edi, offset _ZN12CAnimManager14ms_aAnimBlocksE
loc_4d3957:
push ebx
push edi
call near ptr strcasecmp
add esp, 8
test eax, eax
je short loc_4d3978
mov eax, dword ptr ds:[_ifpFilesAllocated]
inc esi
add edi, 020h
cmp esi, eax
jl short loc_4d3957
loc_4d3972:
pop edi
pop esi
xor eax, eax
pop ebx
ret
loc_4d3978:
mov eax, esi
pop edi
shl eax, 5
pop esi
add eax, offset _ZN12CAnimManager14ms_aAnimBlocksE
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
