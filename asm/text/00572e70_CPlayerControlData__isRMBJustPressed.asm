.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b73419:byte
extern unk_b7342d:byte
public CPlayerControlData__isRMBJustPressed
public loc_572e85
.text segment byte public use32 'CODE'
CPlayerControlData__isRMBJustPressed:
mov al, byte ptr ds:[unk_b73419]
test al, al
je short loc_572e85
mov al, byte ptr ds:[unk_b7342d]
test al, al
jne short loc_572e85
mov al, 1
ret
loc_572e85:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
