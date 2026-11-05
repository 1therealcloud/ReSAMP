.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?terminate@@YAXXZ:near
public ?ArrayUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z
public loc_821d9f
.text segment byte public use32 'CODE'
?ArrayUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z:
mov eax, dword ptr [eax]
cmp dword ptr [eax], 0E06D7363h
je short loc_821d9f
xor eax, eax
ret
loc_821d9f:
jmp near ptr ?terminate@@YAXXZ
.text ends
end
