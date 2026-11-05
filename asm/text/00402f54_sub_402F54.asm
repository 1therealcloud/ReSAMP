.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e4cd:byte
public _sub_402F54
public loc_402f69
.text segment byte public use32 'CODE'
_sub_402F54:
push esi
push edx
push ecx
push ebx
push eax
call dword ptr ds:[unk_c9e4cd]
cmp eax, -1
jne short loc_402f69
call near ptr _sub_4033B2
loc_402f69:
ret
.text ends
end
