.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a14:byte
public sub_819500
public loc_81950f
.text segment byte public use32 'CODE'
sub_819500:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81950f
call dword ptr ds:[unk_8e2a08]
loc_81950f:
jmp dword ptr ds:[unk_8e2a14]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
