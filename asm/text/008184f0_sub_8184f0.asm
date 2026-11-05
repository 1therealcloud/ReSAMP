.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_8184f0
public loc_8184ff
.text segment byte public use32 'CODE'
sub_8184f0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_8184ff
call dword ptr ds:[unk_8e2a08]
loc_8184ff:
mov eax, 025002Dh
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
