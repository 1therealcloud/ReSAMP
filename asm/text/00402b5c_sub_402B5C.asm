.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9e93e:byte
extern unk_c9e9aa:byte
extern unk_c9e9ae:byte
public _sub_402B5C
public loc_402b67
public loc_402b83
public loc_402b8a
.text segment byte public use32 'CODE'
_sub_402B5C:
cmp dword ptr ds:[unk_c9e9ae], 0Ah
je short loc_402b67
jmp short loc_402b8a
loc_402b67:
push 0
push 4
mov eax, dword ptr ds:[unk_c9e9aa]
push eax
call dword ptr ds:[unk_c9e93e]
cmp eax, 1
jne short loc_402b83
mov eax, 0
jmp short loc_402b8a
loc_402b83:
mov eax, 0FFFFFF9Ch
jmp short loc_402b8a
loc_402b8a:
ret
.text ends
end
