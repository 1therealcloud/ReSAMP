.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __exit:near
extern __imp__GetACP@0:byte
extern __imp__GetOEMCP@0:byte
extern _raise:near
extern sub_82d520:near
extern unk_c9af40:byte
extern unk_c9af8c:byte
public _abort
public loc_832f1b
public loc_832f30
public loc_832f44
.text segment byte public use32 'CODE'
_abort:
push 0Ah
call near ptr sub_82d520
push 016h
call near ptr _raise
pop ecx
pop ecx
push 3
call near ptr __exit
int 3
and dword ptr ds:[unk_c9af8c], 0
cmp eax, -2
jne short loc_832f1b
mov dword ptr ds:[unk_c9af8c], 1
jmp dword ptr ds:[__imp__GetOEMCP@0]
loc_832f1b:
cmp eax, -3
jne short loc_832f30
mov dword ptr ds:[unk_c9af8c], 1
jmp dword ptr ds:[__imp__GetACP@0]
loc_832f30:
cmp eax, -4
jne short loc_832f44
mov eax, dword ptr ds:[unk_c9af40]
mov dword ptr ds:[unk_c9af8c], 1
loc_832f44:
ret
.text ends
end
