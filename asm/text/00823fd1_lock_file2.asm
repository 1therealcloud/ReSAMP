.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp_EnterCriticalSection:byte
extern __lock:near
public __lock_file2
public loc_823fe5
.text segment byte public use32 'CODE'
__lock_file2:
mov eax, dword ptr [esp + 4]
cmp eax, 014h
jge short loc_823fe5
add eax, 010h
push eax
call near ptr __lock
pop ecx
ret
loc_823fe5:
mov eax, dword ptr [esp + 8]
add eax, 020h
push eax
call dword ptr ds:[__imp_EnterCriticalSection]
ret
.text ends
end
