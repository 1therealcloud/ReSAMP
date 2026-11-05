.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7341e:byte
extern unk_b73432:byte
public sub_57c460
public loc_57c475
.text segment byte public use32 'CODE'
sub_57c460:
mov al, byte ptr ds:[unk_b7341e]
test al, al
je short loc_57c475
mov al, byte ptr ds:[unk_b73432]
test al, al
jne short loc_57c475
mov al, 1
ret
loc_57c475:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
