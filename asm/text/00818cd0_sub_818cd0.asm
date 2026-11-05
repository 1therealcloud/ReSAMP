.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_818cd0
public loc_818cdf
public loc_818cff
public loc_818d1f
public loc_818d3f
public loc_818d5f
.text segment byte public use32 'CODE'
sub_818cd0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818cdf
call dword ptr ds:[unk_8e2a08]
loc_818cdf:
mov eax, 0170010h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818cff
call dword ptr ds:[unk_8e2a08]
loc_818cff:
mov eax, 0170011h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818d1f
call dword ptr ds:[unk_8e2a08]
loc_818d1f:
mov eax, 0170012h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818d3f
call dword ptr ds:[unk_8e2a08]
loc_818d3f:
mov eax, 0150002h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818d5f
call dword ptr ds:[unk_8e2a08]
loc_818d5f:
mov eax, 0150003h
jmp dword ptr ds:[unk_8e2a0c]
int 3
int 3
int 3
int 3
int 3
int 3
.text ends
end
