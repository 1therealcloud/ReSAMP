.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
public sub_82e99d
public loc_82e9a8
public loc_82e9ab
.text segment byte public use32 'CODE'
sub_82e99d:
cmp esi, 1
je short loc_82e9a8
push dword ptr [ebp - 024h]
call esi
pop ecx
loc_82e9a8:
xor eax, eax
inc eax
loc_82e9ab:
call near ptr __SEH_epilog
ret 4
.text ends
end
