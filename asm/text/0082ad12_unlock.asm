.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __imp__LeaveCriticalSection@4:byte
extern __locktable:byte
public __unlock
.text segment byte public use32 'CODE'
__unlock:
push ebp
mov ebp, esp
mov eax, dword ptr [ebp + 8]
push dword ptr [eax*8 + __locktable]
call dword ptr ds:[__imp__LeaveCriticalSection@4]
pop ebp
ret
.text ends
end
