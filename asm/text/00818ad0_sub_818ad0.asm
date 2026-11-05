.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e2a08:byte
extern unk_8e2a0c:byte
public sub_818ad0
public loc_818adf
.text segment byte public use32 'CODE'
sub_818ad0:
mov eax, dword ptr ds:[unk_8e2a08]
or eax, eax
je short loc_818adf
call dword ptr ds:[unk_8e2a08]
loc_818adf:
mov eax, 01D004Eh
jmp dword ptr ds:[unk_8e2a0c]
db 0CCh,0CCh,0CCh,0CCh,0CCh,0CCh
.text ends
end
