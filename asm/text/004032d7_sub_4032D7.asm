.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e645:byte
public _sub_4032D7
public loc_4032e9
.text segment byte public use32 'CODE'
_sub_4032D7:
push ebx
push eax
call dword ptr ds:[unk_c9e645]
cmp eax, -1
jne short loc_4032e9
call near ptr _sub_4033B2
loc_4032e9:
ret
.text ends
end
