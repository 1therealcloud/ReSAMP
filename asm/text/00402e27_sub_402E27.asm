.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_402DC5:near
extern unk_c9e5ec:byte
public _sub_402E27
public loc_402e3a
public loc_402e42
.text segment byte public use32 'CODE'
_sub_402E27:
push esi
push edi
push 0
push eax
call dword ptr ds:[unk_c9e5ec]
cmp eax, 0
je short loc_402e3a
clc
jmp short loc_402e42
loc_402e3a:
call near ptr _sub_402DC5
stc
jmp short loc_402e42
loc_402e42:
pop edi
pop esi
ret
.text ends
end
