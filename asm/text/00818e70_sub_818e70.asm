.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_818e70
public loc_818e7f
public loc_818e9f
public loc_818ebf
public loc_818edf
public loc_818eff
public loc_818f1f
public loc_818f3f
public loc_818f5f
public loc_818f7f
.text segment byte public use32 'CODE'
sub_818e70:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818e7f
call dword ptr ds:[unk_8e2a08]
loc_818e7f:
mov eax, 015000Fh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818e9f
call dword ptr ds:[unk_8e2a08]
loc_818e9f:
mov eax, 0150010h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818ebf
call dword ptr ds:[unk_8e2a08]
loc_818ebf:
mov eax, 0150011h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818edf
call dword ptr ds:[unk_8e2a08]
loc_818edf:
mov eax, 0150012h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818eff
call dword ptr ds:[unk_8e2a08]
loc_818eff:
mov eax, 0150013h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818f1f
call dword ptr ds:[unk_8e2a08]
loc_818f1f:
mov eax, 0150014h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818f3f
call dword ptr ds:[unk_8e2a08]
loc_818f3f:
mov eax, 0150015h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818f5f
call dword ptr ds:[unk_8e2a08]
loc_818f5f:
mov eax, 0150017h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818f7f
call dword ptr ds:[unk_8e2a08]
loc_818f7f:
mov eax, 0150018h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
