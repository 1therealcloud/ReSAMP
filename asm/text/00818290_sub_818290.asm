.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_818290
public loc_81829f
.text segment byte public use32 'CODE'
sub_818290:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81829f
call dword ptr ds:[unk_8e2a08]
loc_81829f:
mov eax, 0250018h
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
