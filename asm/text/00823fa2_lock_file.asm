.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__EnterCriticalSection@4:byte
extern __lock:near
extern unk_8e2c30:byte
extern unk_8e2e90:byte
public __lock_file
public loc_823fc6
.text segment byte public use32 'CODE'
__lock_file:
mov eax, dword ptr [esp + 4]
mov ecx, offset unk_8e2c30
cmp eax, ecx
jb short loc_823fc6
cmp eax, offset unk_8e2e90
ja short loc_823fc6
sub eax, ecx
sar eax, 5
add eax, 010h
push eax
call near ptr __lock
pop ecx
ret
loc_823fc6:
add eax, 020h
push eax
call dword ptr ds:[__imp__EnterCriticalSection@4]
ret
.text ends
end
