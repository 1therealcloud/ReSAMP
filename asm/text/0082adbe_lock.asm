.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __amsg_exit:near
extern __imp__EnterCriticalSection@4:byte
extern __locktable:byte
extern __mtinitlocknum:near
public __lock
public loc_82ade4
.text segment byte public use32 'CODE'
__lock:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
push esi
lea esi, [eax*8 + __locktable]
cmp dword ptr [esi], 0
jne short loc_82ade4
push eax
call near ptr __mtinitlocknum
test eax, eax
pop ecx
jne short loc_82ade4
push 011h
call near ptr __amsg_exit
pop ecx
loc_82ade4:
push dword ptr [esi]
call dword ptr ds:[__imp__EnterCriticalSection@4]
pop esi
pop ebp
ret
.text ends
end
