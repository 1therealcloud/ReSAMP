.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _memmove:near
extern _strlen:near
public __shift
public loc_826b99
.text segment byte public use32 'CODE'
__shift:
test edi, edi
push esi
mov esi, eax
je short loc_826b99
push esi
call near ptr _strlen
inc eax
push eax
push esi
add esi, edi
push esi
call near ptr _memmove
add esp, 010h
loc_826b99:
pop esi
ret
.text ends
end
