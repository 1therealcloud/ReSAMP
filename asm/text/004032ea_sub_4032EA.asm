.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e657:byte
public _sub_4032EA
public loc_4032fb
.text segment byte public use32 'CODE'
_sub_4032EA:
push eax
call dword ptr ds:[unk_c9e657]
cmp eax, -1
jne short loc_4032fb
call near ptr _sub_4033B2
loc_4032fb:
ret
.text ends
end
