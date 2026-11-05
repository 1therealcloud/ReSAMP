.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __SEH_epilog:near
extern __errno:near
extern __getstream:near
extern __openfile:near
extern __try:near
extern sub_8232ce:near
extern unk_887ef8:byte
public _fsopen
public loc_8232a3
public loc_8232c8
.text segment byte public use32 'CODE'
_fsopen:
push 010h
push offset unk_887ef8
call near ptr __try
call near ptr __getstream
mov dword ptr [ebp - 01Ch], eax
test eax, eax
jne short loc_8232a3
call near ptr __errno
mov dword ptr [eax], 018h
xor eax, eax
jmp short loc_8232c8
loc_8232a3:
and dword ptr [ebp - 4], 0
push eax
push dword ptr [ebp + 010h]
push dword ptr [ebp + 0Ch]
push dword ptr [ebp + 8]
call near ptr __openfile
add esp, 010h
mov dword ptr [ebp - 020h], eax
or dword ptr [ebp - 4], 0FFFFFFFFh
call near ptr sub_8232ce
mov eax, dword ptr [ebp - 020h]
loc_8232c8:
call near ptr __SEH_epilog
ret
.text ends
end
