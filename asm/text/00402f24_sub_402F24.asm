.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_4033B2:near
extern unk_c9e4e5:byte
public _sub_402F24
public loc_402f3b
.text segment byte public use32 'CODE'
_sub_402F24:
push ecx
push edi
push 0
push ebx
push esi
push eax
call dword ptr ds:[unk_c9e4e5]
cmp eax, -1
jne short loc_402f3b
call near ptr _sub_4033B2
loc_402f3b:
ret
.text ends
end
