.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __try:near
extern unk_88bea8:byte
extern unk_88e240:byte
public sub_82beda
public loc_82beed
public loc_82bf0e
public loc_82bf18
.text segment byte public use32 'CODE'
sub_82beda:
push 0Ch
push offset unk_88bea8
call near ptr __try
mov dword ptr [ebp - 01Ch], offset unk_88e240
loc_82beed:
cmp dword ptr [ebp - 01Ch], offset unk_88e240
jae short loc_82bf18
and dword ptr [ebp - 4], 0
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
test eax, eax
je short loc_82bf0e
call eax
jmp short loc_82bf0e
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
loc_82bf0e:
or dword ptr [ebp - 4], 0FFFFFFFFh
add dword ptr [ebp - 01Ch], 4
jmp short loc_82beed
loc_82bf18:
call near ptr __SEH_epilog
ret
.text ends
end
