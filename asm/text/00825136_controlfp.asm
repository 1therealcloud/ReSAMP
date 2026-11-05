.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __control87:near
public __controlfp
.text segment byte public use32 'CODE'
__controlfp:
mov eax, dword ptr [esp + 8]
and eax, 0FFF7FFFFh
push eax
push dword ptr [esp + 8]
call near ptr __control87
pop ecx
pop ecx
ret
.text ends
end
