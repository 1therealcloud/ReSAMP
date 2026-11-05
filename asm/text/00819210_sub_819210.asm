.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_819210
public loc_81921f
public loc_81923f
public loc_81925f
.text segment byte public use32 'CODE'
sub_819210:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81921f
call dword ptr ds:[unk_8e2a08]
loc_81921f:
mov eax, 015002Fh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81923f
call dword ptr ds:[unk_8e2a08]
loc_81923f:
mov eax, 0150030h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81925f
call dword ptr ds:[unk_8e2a08]
loc_81925f:
mov eax, 0150031h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
