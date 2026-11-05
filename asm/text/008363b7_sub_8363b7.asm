.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __errno:near
extern __unlock_fhandle:near
public sub_8363b7
public loc_8363bf
public loc_8363cd
.text segment byte public use32 'CODE'
sub_8363b7:
push ebx
call near ptr __unlock_fhandle
pop ecx
ret
loc_8363bf:
call near ptr __errno
mov dword ptr [eax], 9
or eax, 0FFFFFFFFh
loc_8363cd:
call near ptr __SEH_epilog
ret
.text ends
end
