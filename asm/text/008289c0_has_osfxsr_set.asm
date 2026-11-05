.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __try:near
extern unk_888470:byte
public _has_osfxsr_set
public loc_8289e8
.text segment byte public use32 'CODE'
_has_osfxsr_set:
push 0Ch
push offset unk_888470
call near ptr __try
and dword ptr [ebp - 01Ch], 0
and dword ptr [ebp - 4], 0
movapd xmm0, xmm1
mov dword ptr [ebp - 01Ch], 1
jmp short loc_8289e8
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
loc_8289e8:
or dword ptr [ebp - 4], 0FFFFFFFFh
mov eax, dword ptr [ebp - 01Ch]
call near ptr __SEH_epilog
ret
.text ends
end
