.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e522:byte
public _sub_402F10
public loc_402f23
.text segment byte public use32 'CODE'
_sub_402F10:
push esi
call dword ptr ds:[unk_c9e522]
call dword ptr [esi]
cmp eax, -1
jne short loc_402f23
call near ptr _sub_4033B2
loc_402f23:
ret
.text ends
end
