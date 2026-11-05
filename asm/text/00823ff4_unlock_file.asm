.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LeaveCriticalSection@4:byte
extern __unlock:near
extern unk_8e2c30:byte
extern unk_8e2e90:byte
public __unlock_file
public loc_824018
.text segment byte public use32 'CODE'
__unlock_file:
mov eax, dword ptr [esp + 4]
mov ecx, offset unk_8e2c30
cmp eax, ecx
jb short loc_824018
cmp eax, offset unk_8e2e90
ja short loc_824018
sub eax, ecx
sar eax, 5
add eax, 010h
push eax
call near ptr __unlock
pop ecx
ret
loc_824018:
add eax, 020h
push eax
call dword ptr ds:[__imp__LeaveCriticalSection@4]
ret
.text ends
end
