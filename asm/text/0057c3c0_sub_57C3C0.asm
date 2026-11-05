.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
public _sub_57C3C0
public loc_57c3d5
.text segment byte public use32 'CODE'
_sub_57C3C0:
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
test al, al
jne short loc_57c3d5
mov al, byte ptr ds:[_ZN4CPad23OldMouseControllerStateE]
test al, al
je short loc_57c3d5
mov al, 1
ret
loc_57c3d5:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
