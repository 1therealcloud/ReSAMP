.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_8198a0
public loc_8198af
.text segment byte public use32 'CODE'
sub_8198a0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_8198af
call dword ptr ds:[unk_8e2a08]
loc_8198af:
mov eax, 020005h
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
