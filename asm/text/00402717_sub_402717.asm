.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e740:byte
extern unk_c9e86e:byte
extern unk_c9e872:byte
extern unk_c9e87a:byte
extern unk_c9e8c5:byte
extern unk_c9e9ae:byte
public _sub_402717
public loc_40272b
public loc_402771
public loc_402778
.text segment byte public use32 'CODE'
_sub_402717:
pushad
cmp dword ptr ds:[unk_c9e9ae], 1
je short loc_40272b
push ecx
push edx
call dword ptr ds:[unk_c9e740]
jmp short loc_402778
loc_40272b:
push edx
push ecx
lea eax, ds:[unk_c9e8c5]
push 0
push 080h
push 3
push 0
push 0
push 0C0000000h
push eax
call dword ptr ds:[unk_c9e872]
pop ecx
pop edx
cmp eax, -1
je short loc_402771
push eax
push 0
push 0
push ecx
push edx
push 0
push 0
push 3
push eax
call dword ptr ds:[unk_c9e87a]
call dword ptr ds:[unk_c9e86e]
sub eax, eax
jmp short loc_402778
loc_402771:
popad
mov eax, 0FFFFFF9Ch
ret
loc_402778:
popad
ret
.text ends
end
