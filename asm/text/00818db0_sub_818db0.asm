.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_818db0
public loc_818dbf
public loc_818ddf
public loc_818dff
public loc_818e1f
public loc_818e3f
public loc_818e5f
.text segment byte public use32 'CODE'
sub_818db0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818dbf
call dword ptr ds:[unk_8e2a08]
loc_818dbf:
mov eax, 0150008h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818ddf
call dword ptr ds:[unk_8e2a08]
loc_818ddf:
mov eax, 0150009h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818dff
call dword ptr ds:[unk_8e2a08]
loc_818dff:
mov eax, 015000Ah
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818e1f
call dword ptr ds:[unk_8e2a08]
loc_818e1f:
mov eax, 015000Bh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818e3f
call dword ptr ds:[unk_8e2a08]
loc_818e3f:
mov eax, 015000Ch
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818e5f
call dword ptr ds:[unk_8e2a08]
loc_818e5f:
mov eax, 015000Dh
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
