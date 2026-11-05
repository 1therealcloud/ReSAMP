.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b73186:byte
extern unk_b73188:byte
extern unk_b733f6:byte
extern unk_b733f8:byte
public CPad__isMenuKeyJustPressed
public loc_744d64
public loc_744d78
public loc_744d7e
.text segment byte public use32 'CODE'
CPad__isMenuKeyJustPressed:
cmp word ptr ds:[unk_b733f6], 0
je short loc_744d64
cmp word ptr ds:[unk_b73186], 0
je short loc_744d78
loc_744d64:
cmp word ptr ds:[unk_b733f8], 0
je short loc_744d7e
cmp word ptr ds:[unk_b73188], 0
jne short loc_744d7e
loc_744d78:
mov eax, 1
ret
loc_744d7e:
xor eax, eax
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
