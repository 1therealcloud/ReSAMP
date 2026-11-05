.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?terminate@@YAXXZ:near
extern __getptd:near
public ?FrameUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z
public loc_826f89
.text segment byte public use32 'CODE'
?FrameUnwindFilter@@YAHPAU_EXCEPTION_POINTERS@@@Z:
mov eax, dword ptr [eax]
cmp dword ptr [eax], 0E06D7363h
je short loc_826f89
xor eax, eax
ret
loc_826f89:
call near ptr __getptd
and dword ptr [eax + 080h], 0
jmp near ptr ?terminate@@YAXXZ
.text ends
end
