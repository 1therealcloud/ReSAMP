.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public ____lc_collate_cp_func
public loc_830577
.text segment byte public use32 'CODE'
____lc_collate_cp_func:
call near ptr __getptd
mov eax, dword ptr [eax + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_830577
call near ptr ___updatetlocinfo
loc_830577:
mov eax, dword ptr [eax + 8]
ret
.text ends
end
