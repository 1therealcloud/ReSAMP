.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __getptd:near
extern __try:near
extern _abort:near
extern unk_888350:byte
public ?terminate@@YAXXZ
public loc_827abe
public loc_827ac2
.text segment byte public use32 'CODE'
?terminate@@YAXXZ:
push 8
push offset unk_888350
call near ptr __try
call near ptr __getptd
cmp dword ptr [eax + 06Ch], 0
je short loc_827ac2
and dword ptr [ebp - 4], 0
call near ptr __getptd
call dword ptr [eax + 06Ch]
jmp short loc_827abe
xor eax, eax
inc eax
ret
mov esp, dword ptr [ebp - 018h]
loc_827abe:
or dword ptr [ebp - 4], 0FFFFFFFFh
loc_827ac2:
jmp near ptr _abort
.text ends
end
