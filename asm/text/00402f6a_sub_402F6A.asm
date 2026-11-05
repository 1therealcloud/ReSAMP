.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e4c2:byte
public _sub_402F6A
public loc_402f7c
.text segment byte public use32 'CODE'
_sub_402F6A:
push ebx
push eax
call dword ptr ds:[unk_c9e4c2]
cmp eax, -1
jne short loc_402f7c
call near ptr _sub_4033B2
loc_402f7c:
ret
.text ends
end
