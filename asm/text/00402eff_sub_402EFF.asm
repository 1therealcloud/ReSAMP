.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e50b:byte
public _sub_402EFF
public loc_402f0f
.text segment byte public use32 'CODE'
_sub_402EFF:
call dword ptr ds:[unk_c9e50b]
cmp eax, -1
jne short loc_402f0f
call near ptr _sub_4033B2
loc_402f0f:
ret
.text ends
end
