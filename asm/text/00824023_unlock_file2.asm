.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LeaveCriticalSection@4:byte
extern __unlock:near
public __unlock_file2
public loc_824037
.text segment byte public use32 'CODE'
__unlock_file2:
mov eax, dword ptr [esp + 4]
cmp eax, 014h
jge short loc_824037
add eax, 010h
push eax
call near ptr __unlock
pop ecx
ret
loc_824037:
mov eax, dword ptr [esp + 8]
add eax, 020h
push eax
call dword ptr ds:[__imp__LeaveCriticalSection@4]
ret
.text ends
end
