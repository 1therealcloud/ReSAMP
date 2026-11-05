.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __fflush_lk:near
extern __lock_file:near
extern __try:near
extern sub_823db1:near
extern sub_823ecc:near
extern unk_888018:byte
public _fflush
public loc_823ea2
public loc_823ec6
.text segment byte public use32 'CODE'
_fflush:
push 0Ch
push offset unk_888018
call near ptr __try
xor esi, esi
cmp dword ptr [ebp + 8], esi
jne short loc_823ea2
push esi
call near ptr sub_823db1
pop ecx
jmp short loc_823ec6
loc_823ea2:
push dword ptr [ebp + 8]
call near ptr __lock_file
pop ecx
mov dword ptr [ebp - 4], esi
push dword ptr [ebp + 8]
call near ptr __fflush_lk
pop ecx
mov dword ptr [ebp - 01Ch], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_823ecc
mov eax, dword ptr [ebp - 01Ch]
loc_823ec6:
call near ptr __SEH_epilog
ret
.text ends
end
