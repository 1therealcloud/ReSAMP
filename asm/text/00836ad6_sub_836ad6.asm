.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __errno:near
extern __imp__InterlockedExchange@8:byte
extern __imp__RaiseException@16:byte
public sub_836ad6
public loc_836ae4
.text segment byte public use32 'CODE'
sub_836ad6:
call near ptr __errno
mov dword ptr [eax], 9
or eax, 0FFFFFFFFh
loc_836ae4:
call near ptr __SEH_epilog
ret
int 3
int 3
int 3
int 3
int 3
int 3
jmp dword ptr ds:[__imp__InterlockedExchange@8]
jmp dword ptr ds:[__imp__RaiseException@16]
.text ends
end
