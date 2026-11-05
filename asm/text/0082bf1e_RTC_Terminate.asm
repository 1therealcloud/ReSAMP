.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __try:near
extern unk_88beb8:byte
extern unk_88e248:byte
public __RTC_Terminate
public loc_82bf31
public loc_82bf52
public loc_82bf5c
.text segment byte public use32 'CODE'
__RTC_Terminate:
push 0Ch
push offset unk_88beb8
call near ptr __try
mov dword ptr [ebp - 01Ch], offset unk_88e248
loc_82bf31:
cmp dword ptr [ebp - 01Ch], offset unk_88e248
jae short loc_82bf5c
and dword ptr [ebp - 4], 0
mov eax, dword ptr [ebp - 01Ch]
mov eax, dword ptr [eax]
test eax, eax
je short loc_82bf52
call eax
jmp short loc_82bf52
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
loc_82bf52:
or dword ptr [ebp - 4], 0FFFFFFFFh
add dword ptr [ebp - 01Ch], 4
jmp short loc_82bf31
loc_82bf5c:
call near ptr __SEH_epilog
ret
.text ends
end
