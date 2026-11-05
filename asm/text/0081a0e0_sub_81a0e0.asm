.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_81a0e0
public loc_81a0ef
public loc_81a10f
public loc_81a12f
public loc_81a14f
public loc_81a16f
.text segment byte public use32 'CODE'
sub_81a0e0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a0ef
call dword ptr ds:[unk_8e2a08]
loc_81a0ef:
mov eax, 020062h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a10f
call dword ptr ds:[unk_8e2a08]
loc_81a10f:
mov eax, 020066h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a12f
call dword ptr ds:[unk_8e2a08]
loc_81a12f:
mov eax, 020067h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a14f
call dword ptr ds:[unk_8e2a08]
loc_81a14f:
mov eax, 020068h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a16f
call dword ptr ds:[unk_8e2a08]
loc_81a16f:
mov eax, 020069h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
