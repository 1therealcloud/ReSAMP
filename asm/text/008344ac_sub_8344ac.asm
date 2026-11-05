.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern ___doserrno:near
extern __errno:near
public sub_8344ac
public loc_8344c4
.text segment byte public use32 'CODE'
sub_8344ac:
call near ptr __errno
mov dword ptr [eax], 9
call near ptr ___doserrno
and dword ptr [eax], 0
or edx, 0FFFFFFFFh
mov eax, edx
loc_8344c4:
call near ptr __SEH_epilog
ret
.text ends
end
