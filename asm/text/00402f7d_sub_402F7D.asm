.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e4b7:byte
public _sub_402F7D
public loc_402f90
.text segment byte public use32 'CODE'
_sub_402F7D:
push ebx
push esi
push eax
call dword ptr ds:[unk_c9e4b7]
cmp eax, -1
jne short loc_402f90
call near ptr _sub_4033B2
loc_402f90:
ret
.text ends
end
