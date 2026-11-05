.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_402DC5:near
extern unk_c9e86e:byte
public _sub_402E45
public loc_402e5c
public loc_402e64
.text segment byte public use32 'CODE'
_sub_402E45:
push esi
push edi
and ebx, 0FFFFh
push ebx
call dword ptr ds:[unk_c9e86e]
cmp eax, 0
je short loc_402e5c
clc
jmp short loc_402e64
loc_402e5c:
call near ptr _sub_402DC5
stc
jmp short loc_402e64
loc_402e64:
pop edi
pop esi
ret
.text ends
end
