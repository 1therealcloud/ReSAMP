.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_81a300
public loc_81a30f
public loc_81a32f
public loc_81a34f
public loc_81a36f
public loc_81a38f
public loc_81a3af
.text segment byte public use32 'CODE'
sub_81a300:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a30f
call dword ptr ds:[unk_8e2a08]
loc_81a30f:
mov eax, 020078h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a32f
call dword ptr ds:[unk_8e2a08]
loc_81a32f:
mov eax, 020079h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a34f
call dword ptr ds:[unk_8e2a08]
loc_81a34f:
mov eax, 02007Ah
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a36f
call dword ptr ds:[unk_8e2a08]
loc_81a36f:
mov eax, 02007Bh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a38f
call dword ptr ds:[unk_8e2a08]
loc_81a38f:
mov eax, 02007Ch
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a3af
call dword ptr ds:[unk_8e2a08]
loc_81a3af:
mov eax, 02007Dh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
