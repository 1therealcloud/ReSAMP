.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e669:byte
public _sub_4032FC
public loc_40330f
.text segment byte public use32 'CODE'
_sub_4032FC:
push ebx
push ecx
push eax
call dword ptr ds:[unk_c9e669]
cmp eax, -1
jne short loc_40330f
call near ptr _sub_4033B2
loc_40330f:
ret
.text ends
end
