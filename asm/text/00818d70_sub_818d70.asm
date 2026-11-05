.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_818d70
public loc_818d7f
public loc_818d9f
.text segment byte public use32 'CODE'
sub_818d70:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818d7f
call dword ptr ds:[unk_8e2a08]
loc_818d7f:
mov eax, 0150006h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818d9f
call dword ptr ds:[unk_8e2a08]
loc_818d9f:
mov eax, 0150007h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
