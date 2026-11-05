.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_96917c:byte
extern unk_96917d:byte
extern unk_96917e:byte
public CCheat__RecruitCheatsEnabled
public loc_60939e
.text segment byte public use32 'CODE'
CCheat__RecruitCheatsEnabled:
mov al, byte ptr ds:[unk_96917c]
test al, al
jne short loc_60939e
mov al, byte ptr ds:[unk_96917d]
test al, al
jne short loc_60939e
mov al, byte ptr ds:[unk_96917e]
test al, al
jne short loc_60939e
xor al, al
ret
loc_60939e:
mov al, 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
