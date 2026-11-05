.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _sub_40335F:near
extern _sub_403379:near
extern unk_c9e1c9:byte
extern unk_c9e6af:byte
public _sub_403317
public loc_403344
public loc_403350
public loc_403357
.text segment byte public use32 'CODE'
_sub_403317:
push ecx
push edx
cmp eax, 0
jne short loc_403350
push ebx
push ebx
mov eax, 1
push eax
mov eax, 01F0003h
push eax
call dword ptr ds:[unk_c9e6af]
pop ebx
cmp eax, 0
jne short loc_403344
call near ptr _sub_40335F
mov dword ptr ds:[unk_c9e1c9], eax
jmp short loc_403357
loc_403344:
mov dword ptr ds:[unk_c9e1c9], eax
call near ptr _sub_403379
jmp short loc_403350
loc_403350:
mov dword ptr ds:[unk_c9e1c9], eax
jmp short loc_403357
loc_403357:
mov eax, dword ptr ds:[unk_c9e1c9]
pop edx
pop ecx
ret
.text ends
end
