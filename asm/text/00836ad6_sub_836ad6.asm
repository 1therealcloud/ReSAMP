.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __errno:near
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
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0FFh,025h,018h,082h,085h,00h,0FFh,025h,014h,082h
db 085h,00h
.text ends
end
