.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __try:near
extern sub_821d7a:near
extern unk_887e30:byte
public __vector_constructor
public loc_821d47
public loc_821d62
.text segment byte public use32 'CODE'
__vector_constructor:
push 010h
push offset unk_887e30
call near ptr __try
xor eax, eax
mov dword ptr [ebp - 01Ch], eax
mov dword ptr [ebp - 4], eax
mov dword ptr [ebp - 020h], eax
loc_821d47:
mov eax, dword ptr [ebp - 020h]
cmp eax, dword ptr [ebp + 010h]
jge short loc_821d62
mov esi, dword ptr [ebp + 8]
mov ecx, esi
call dword ptr [ebp + 014h]
add esi, dword ptr [ebp + 0Ch]
mov dword ptr [ebp + 8], esi
inc dword ptr [ebp - 020h]
jmp short loc_821d47
loc_821d62:
mov dword ptr [ebp - 01Ch], 1
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_821d7a
call near ptr __SEH_epilog
ret 014h
.text ends
end
