.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern ___doserrno:near
extern __errno:near
public sub_82b8f6
public loc_82b90c
.text segment byte public use32 'CODE'
sub_82b8f6:
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
and dword ptr [eax], 0
or eax, 0FFFFFFFFh
loc_82b90c:
call near ptr __SEH_epilog
ret
.text ends
end
