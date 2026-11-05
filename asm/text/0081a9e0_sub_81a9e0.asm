.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_81a9e0
public loc_81a9ef
public loc_81aa0f
public loc_81aa2f
public loc_81aa4f
public loc_81aa6f
public loc_81aa8f
public loc_81aaaf
public loc_81aacf
public loc_81aaef
public loc_81ab0f
public loc_81ab2f
public loc_81ab4f
public loc_81ab6f
.text segment byte public use32 'CODE'
sub_81a9e0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81a9ef
call dword ptr ds:[unk_8e2a08]
loc_81a9ef:
mov eax, 0200D5h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81aa0f
call dword ptr ds:[unk_8e2a08]
loc_81aa0f:
mov eax, 0200D7h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81aa2f
call dword ptr ds:[unk_8e2a08]
loc_81aa2f:
mov eax, 0200D8h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81aa4f
call dword ptr ds:[unk_8e2a08]
loc_81aa4f:
mov eax, 0200D9h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81aa6f
call dword ptr ds:[unk_8e2a08]
loc_81aa6f:
mov eax, 0200DDh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81aa8f
call dword ptr ds:[unk_8e2a08]
loc_81aa8f:
mov eax, 0200DEh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81aaaf
call dword ptr ds:[unk_8e2a08]
loc_81aaaf:
mov eax, 0200E1h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81aacf
call dword ptr ds:[unk_8e2a08]
loc_81aacf:
mov eax, 0200E2h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81aaef
call dword ptr ds:[unk_8e2a08]
loc_81aaef:
mov eax, 0200EBh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81ab0f
call dword ptr ds:[unk_8e2a08]
loc_81ab0f:
mov eax, 0200ECh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81ab2f
call dword ptr ds:[unk_8e2a08]
loc_81ab2f:
mov eax, 0200EDh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81ab4f
call dword ptr ds:[unk_8e2a08]
loc_81ab4f:
mov eax, 0200EEh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81ab6f
call dword ptr ds:[unk_8e2a08]
loc_81ab6f:
mov eax, 0200EFh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
