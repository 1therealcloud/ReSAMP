.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_ba677b:byte
extern unk_ba67a4:byte
extern unk_ba6831:byte
public _ZN5CGame18InitAfterLostFocusEv
public loc_53bc79
.text segment byte public use32 'CODE'
_ZN5CGame18InitAfterLostFocusEv:
mov al, byte ptr ds:[unk_ba6831]
test al, al
jne short loc_53bc79
mov al, byte ptr ds:[unk_ba67a4]
test al, al
jne short loc_53bc79
mov byte ptr ds:[unk_ba677b], 1
loc_53bc79:
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
