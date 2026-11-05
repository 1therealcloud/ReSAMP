.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_402DC5:near
extern unk_c9e452:byte
extern unk_c9e5dc:byte
public _sub_402DF2
public loc_402e1c
public loc_402e24
.text segment byte public use32 'CODE'
_sub_402DF2:
push esi
push edi
push 0
lea eax, ds:[unk_c9e452]
push eax
push ecx
push edx
and ebx, 0FFFFh
push ebx
call dword ptr ds:[unk_c9e5dc]
cmp eax, 0
je short loc_402e1c
lea esi, ds:[unk_c9e452]
mov eax, dword ptr [esi]
clc
jmp short loc_402e24
loc_402e1c:
call near ptr _sub_402DC5
stc
jmp short loc_402e24
loc_402e24:
pop edi
pop esi
ret
.text ends
end
