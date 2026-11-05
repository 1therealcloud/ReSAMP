.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
public ?IsExceptionObjectToBeDestroyed@@YAHPAX@Z
public loc_821734
public loc_82173f
public loc_821745
.text segment byte public use32 'CODE'
?IsExceptionObjectToBeDestroyed@@YAHPAX@Z:
call near ptr __getptd
mov eax, dword ptr [eax + 084h]
jmp short loc_82173f
loc_821734:
mov ecx, dword ptr [eax]
cmp ecx, dword ptr [esp + 4]
je short loc_821745
mov eax, dword ptr [eax + 4]
loc_82173f:
test eax, eax
jne short loc_821734
inc eax
ret
loc_821745:
xor eax, eax
ret
.text ends
end
