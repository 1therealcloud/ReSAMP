.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_8192b0
public loc_8192bf
public loc_8192df
public loc_8192ff
public loc_81931f
public loc_81933f
public loc_81935f
public loc_81937f
.text segment byte public use32 'CODE'
sub_8192b0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_8192bf
call dword ptr ds:[unk_8e2a08]
loc_8192bf:
mov eax, 0150034h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_8192df
call dword ptr ds:[unk_8e2a08]
loc_8192df:
mov eax, 0150036h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_8192ff
call dword ptr ds:[unk_8e2a08]
loc_8192ff:
mov eax, 0150038h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81931f
call dword ptr ds:[unk_8e2a08]
loc_81931f:
mov eax, 015003Bh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81933f
call dword ptr ds:[unk_8e2a08]
loc_81933f:
mov eax, 015003Ch
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81935f
call dword ptr ds:[unk_8e2a08]
loc_81935f:
mov eax, 015003Dh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81937f
call dword ptr ds:[unk_8e2a08]
loc_81937f:
mov eax, 015003Eh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
