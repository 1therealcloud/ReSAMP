.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e763:byte
extern unk_c9e775:byte
public _sub_4027CD
public loc_4027ea
public loc_402804
public loc_402805
.text segment byte public use32 'CODE'
_sub_4027CD:
pushad
push eax
push ecx
push edx
test ax, 1
je short loc_4027ea
push ecx
push edx
call dword ptr ds:[unk_c9e763]
cmp eax, 0
je short loc_4027ea
pop edx
pop ecx
pop eax
stc
jmp short loc_402805
loc_4027ea:
pop edx
pop ecx
pop eax
test ax, 2
je short loc_402804
push ecx
push edx
call dword ptr ds:[unk_c9e775]
cmp ax, 0
je short loc_402804
stc
jmp short loc_402805
loc_402804:
clc
loc_402805:
popad
ret
.text ends
end
