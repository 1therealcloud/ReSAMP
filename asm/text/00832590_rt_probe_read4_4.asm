.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __try:near
extern unk_88db60:byte
public __rt_probe_read4@4
public loc_8325ad
public loc_8325c1
public loc_8325c6
.text segment byte public use32 'CODE'
__rt_probe_read4@4:
push 0Ch
push offset unk_88db60
call near ptr __try
and dword ptr [ebp - 4], 0
mov eax, dword ptr [ebp + 8]
mov eax, dword ptr [eax]
xor eax, eax
inc eax
mov dword ptr [ebp - 01Ch], eax
jmp short loc_8325c6
loc_8325ad:
mov eax, dword ptr [ebp - 014h]
mov eax, dword ptr [eax]
mov eax, dword ptr [eax]
xor ecx, ecx
cmp eax, 0C0000005h
sete cl
mov eax, ecx
ret
loc_8325c1:
mov esp, dword ptr [ebp - 018h]
xor eax, eax
loc_8325c6:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr __SEH_epilog
ret 4
db 0CCh,0CCh
.text ends
end
