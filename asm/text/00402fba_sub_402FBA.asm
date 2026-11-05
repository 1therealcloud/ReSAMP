.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e495:byte
public _sub_402FBA
public loc_402fce
.text segment byte public use32 'CODE'
_sub_402FBA:
push eax
push ebx
push esi
push edx
call dword ptr ds:[unk_c9e495]
cmp eax, -1
jne short loc_402fce
call near ptr _sub_4033B2
loc_402fce:
ret
.text ends
end
