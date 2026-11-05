.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __try:near
extern sub_821e4a:near
extern unk_887e50:byte
public __vector_destructor
public loc_821e22
public loc_821e32
.text segment byte public use32 'CODE'
__vector_destructor:
push 0Ch
push offset unk_887e50
call near ptr __try
and dword ptr [ebp - 01Ch], 0
mov esi, dword ptr [ebp + 0Ch]
mov eax, esi
imul eax, dword ptr [ebp + 010h]
add dword ptr [ebp + 8], eax
and dword ptr [ebp - 4], 0
loc_821e22:
dec dword ptr [ebp + 010h]
js short loc_821e32
sub dword ptr [ebp + 8], esi
mov ecx, dword ptr [ebp + 8]
call dword ptr [ebp + 014h]
jmp short loc_821e22
loc_821e32:
mov dword ptr [ebp - 01Ch], 1
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_821e4a
call near ptr __SEH_epilog
ret 010h
.text ends
end
