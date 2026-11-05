.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_81d680
public loc_81d68f
.text segment byte public use32 'CODE'
sub_81d680:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81d68f
call dword ptr ds:[unk_8e2a08]
loc_81d68f:
mov eax, 0F000Dh
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
