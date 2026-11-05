.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock:near
public sub_82ecd7
public loc_82ece3
.text segment byte public use32 'CODE'
sub_82ecd7:
cmp dword ptr [ebp - 01Ch], ecx
je short loc_82ece3
push ecx
call near ptr __unlock
pop ecx
loc_82ece3:
ret
.text ends
end
