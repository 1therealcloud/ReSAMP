.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_819270
public loc_81927f
public loc_81929f
.text segment byte public use32 'CODE'
sub_819270:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81927f
call dword ptr ds:[unk_8e2a08]
loc_81927f:
mov eax, 0150032h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81929f
call dword ptr ds:[unk_8e2a08]
loc_81929f:
mov eax, 0150033h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
