.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __errno:near
public sub_82c0a5
public loc_82c0b3
.text segment byte public use32 'CODE'
sub_82c0a5:
call near ptr __errno
mov dword ptr [eax], 9
or eax, 0FFFFFFFFh
loc_82c0b3:
call near ptr __SEH_epilog
ret
.text ends
end
