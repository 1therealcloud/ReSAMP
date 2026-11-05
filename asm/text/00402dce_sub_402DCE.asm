.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_402DC5:near
extern unk_c9e333:byte
extern unk_c9e5cf:byte
public _sub_402DCE
public loc_402de7
public loc_402def
.text segment byte public use32 'CODE'
_sub_402DCE:
push esi
push edi
push eax
lea eax, ds:[unk_c9e333]
push eax
push edx
call dword ptr ds:[unk_c9e5cf]
cmp eax, -1
je short loc_402de7
clc
jmp short loc_402def
loc_402de7:
call near ptr _sub_402DC5
stc
jmp short loc_402def
loc_402def:
pop edi
pop esi
ret
.text ends
end
