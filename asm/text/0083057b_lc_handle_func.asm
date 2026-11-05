.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ___updatetlocinfo:near
extern __getptd:near
extern unk_8e2f14:byte
public ____lc_handle_func
public loc_830590
.text segment byte public use32 'CODE'
____lc_handle_func:
call near ptr __getptd
mov eax, dword ptr [eax + 064h]
cmp eax, dword ptr ds:[unk_8e2f14]
je short loc_830590
call near ptr ___updatetlocinfo
loc_830590:
add eax, 0Ch
ret
.text ends
end
