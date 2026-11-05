.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e470:byte
public _sub_40326D
public loc_403280
.text segment byte public use32 'CODE'
_sub_40326D:
push eax
push ebx
push ecx
call dword ptr ds:[unk_c9e470]
cmp eax, -1
jne short loc_403280
call near ptr _sub_4033B2
loc_403280:
ret
.text ends
end
