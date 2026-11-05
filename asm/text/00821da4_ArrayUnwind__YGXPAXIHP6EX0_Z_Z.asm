.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __try:near
extern unk_887e40:byte
public ?__ArrayUnwind@@YGXPAXIHP6EX0@Z@Z
public loc_821db4
public loc_821dc7
.text segment byte public use32 'CODE'
?__ArrayUnwind@@YGXPAXIHP6EX0@Z@Z:
push 014h
push offset unk_887e40
call near ptr __try
and dword ptr [ebp - 4], 0
loc_821db4:
dec dword ptr [ebp + 010h]
js short loc_821dc7
mov ecx, dword ptr [ebp + 8]
sub ecx, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 8], ecx
call dword ptr [ebp + 014h]
jmp short loc_821db4
loc_821dc7:
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr __SEH_epilog
ret 010h
.text ends
end
