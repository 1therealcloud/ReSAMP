.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad23NewMouseControllerStateE:byte
extern _ZN4CPad23OldMouseControllerStateE:byte
public isLMBJustPressed
public loc_4d5a15
.text segment byte public use32 'CODE'
isLMBJustPressed:
mov al, byte ptr ds:[_ZN4CPad23NewMouseControllerStateE]
test al, al
je short loc_4d5a15
mov al, byte ptr ds:[_ZN4CPad23OldMouseControllerStateE]
test al, al
jne short loc_4d5a15
mov al, 1
ret
loc_4d5a15:
xor al, al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
