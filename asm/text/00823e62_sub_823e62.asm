.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern sub_823e7d:near
public sub_823e62
public loc_823e77
.text segment byte public use32 'CODE'
sub_823e62:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_823e7d
cmp dword ptr [ebp + 8], 1
mov eax, dword ptr [ebp - 01Ch]
je short loc_823e77
mov eax, dword ptr [ebp - 020h]
loc_823e77:
call near ptr __SEH_epilog
ret
.text ends
end
