.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a10:byte
public sub_8194e0
public loc_8194ef
.text segment byte public use32 'CODE'
sub_8194e0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_8194ef
call dword ptr ds:[unk_8e2a08]
loc_8194ef:
jmp dword ptr ds:[unk_8e2a10]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
