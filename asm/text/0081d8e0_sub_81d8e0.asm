.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_81d8e0
public loc_81d8ef
.text segment byte public use32 'CODE'
sub_81d8e0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_81d8ef
call dword ptr ds:[unk_8e2a08]
loc_81d8ef:
mov eax, 0F0067h
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
