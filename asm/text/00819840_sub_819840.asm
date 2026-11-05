.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_819840
public loc_81984f
.text segment byte public use32 'CODE'
sub_819840:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81984f
call dword ptr ds:[unk_8e2a08]
loc_81984f:
mov eax, 020002h
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
