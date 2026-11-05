.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __unlock_fhandle:near
public sub_834324
public loc_834333
.text segment byte public use32 'CODE'
sub_834324:
cmp dword ptr [ebp - 01Ch], 0
je short loc_834333
push dword ptr [ebp - 020h]
call near ptr __unlock_fhandle
pop ecx
loc_834333:
ret
.text ends
end
