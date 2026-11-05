.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e49e:byte
public _sub_402FA5
public loc_402fb9
.text segment byte public use32 'CODE'
_sub_402FA5:
push eax
push ebx
push ecx
push edx
call dword ptr ds:[unk_c9e49e]
cmp eax, -1
jne short loc_402fb9
call near ptr _sub_4033B2
loc_402fb9:
ret
.text ends
end
