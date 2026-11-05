.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e625:byte
public _sub_4032B3
public loc_4032c4
.text segment byte public use32 'CODE'
_sub_4032B3:
push eax
call dword ptr ds:[unk_c9e625]
cmp eax, -1
jne short loc_4032c4
call near ptr _sub_4033B2
loc_4032c4:
ret
.text ends
end
