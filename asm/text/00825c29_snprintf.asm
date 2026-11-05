.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __flsbuf:near
extern __output:near
public __snprintf
public loc_825c6d
public loc_825c7a
.text segment byte public use32 'CODE'
__snprintf:
push ebp
mov ebp, esp
sub esp, 020h
mov eax, dword ptr [ebp + 0Ch]
push esi
mov esi, dword ptr [ebp + 8]
mov dword ptr [ebp - 01Ch], eax
push edi
lea eax, [ebp + 014h]
push eax
push dword ptr [ebp + 010h]
lea eax, [ebp - 020h]
push eax
mov dword ptr [ebp - 014h], 042h
mov dword ptr [ebp - 018h], esi
mov dword ptr [ebp - 020h], esi
call near ptr __output
add esp, 0Ch
test esi, esi
mov edi, eax
je short loc_825c7a
dec dword ptr [ebp - 01Ch]
js short loc_825c6d
mov eax, dword ptr [ebp - 020h]
and byte ptr [eax], 0
jmp short loc_825c7a
loc_825c6d:
lea eax, [ebp - 020h]
push eax
push 0
call near ptr __flsbuf
pop ecx
pop ecx
loc_825c7a:
mov eax, edi
pop edi
pop esi
leave
ret
.text ends
end
