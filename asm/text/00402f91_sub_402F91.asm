.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e4ae:byte
public _sub_402F91
public loc_402fa4
.text segment byte public use32 'CODE'
_sub_402F91:
push edi
push esi
push eax
call dword ptr ds:[unk_c9e4ae]
cmp eax, -1
jne short loc_402fa4
call near ptr _sub_4033B2
loc_402fa4:
ret
.text ends
end
