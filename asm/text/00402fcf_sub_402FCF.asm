.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e48c:byte
public _sub_402FCF
public loc_402fe2
.text segment byte public use32 'CODE'
_sub_402FCF:
push eax
push ebx
push ecx
call dword ptr ds:[unk_c9e48c]
cmp eax, -1
jne short loc_402fe2
call near ptr _sub_4033B2
loc_402fe2:
ret
.text ends
end
