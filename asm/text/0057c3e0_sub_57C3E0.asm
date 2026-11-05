.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b7341a:byte
extern unk_b7342e:byte
public _sub_57C3E0
public loc_57c3f5
.text segment byte public use32 'CODE'
_sub_57C3E0:
mov al, byte ptr ds:[unk_b7341a]
test al, al
je short loc_57c3f5
mov al, byte ptr ds:[unk_b7342e]
test al, al
jne short loc_57c3f5
mov al, 1
ret
loc_57c3f5:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
