.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_81a180
public loc_81a18f
public loc_81a1af
public loc_81a1cf
public loc_81a1ef
public loc_81a20f
public loc_81a22f
public loc_81a24f
public loc_81a26f
public loc_81a28f
public loc_81a2af
public loc_81a2cf
public loc_81a2ef
.text segment byte public use32 'CODE'
sub_81a180:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a18f
call dword ptr ds:[unk_8e2a08]
loc_81a18f:
mov eax, 02006Ah
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a1af
call dword ptr ds:[unk_8e2a08]
loc_81a1af:
mov eax, 02006Bh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a1cf
call dword ptr ds:[unk_8e2a08]
loc_81a1cf:
mov eax, 02006Ch
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a1ef
call dword ptr ds:[unk_8e2a08]
loc_81a1ef:
mov eax, 02006Dh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a20f
call dword ptr ds:[unk_8e2a08]
loc_81a20f:
mov eax, 02006Eh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a22f
call dword ptr ds:[unk_8e2a08]
loc_81a22f:
mov eax, 02006Fh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a24f
call dword ptr ds:[unk_8e2a08]
loc_81a24f:
mov eax, 020070h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a26f
call dword ptr ds:[unk_8e2a08]
loc_81a26f:
mov eax, 020071h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a28f
call dword ptr ds:[unk_8e2a08]
loc_81a28f:
mov eax, 020072h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a2af
call dword ptr ds:[unk_8e2a08]
loc_81a2af:
mov eax, 020073h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a2cf
call dword ptr ds:[unk_8e2a08]
loc_81a2cf:
mov eax, 020074h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a2ef
call dword ptr ds:[unk_8e2a08]
loc_81a2ef:
mov eax, 020077h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
