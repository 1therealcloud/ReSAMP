.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CAESoundManager13PauseManuallyEh
.text segment byte public use32 'CODE'
_ZN15CAESoundManager13PauseManuallyEh:
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 08CB5h], al
ret 4
db 090h,090h,090h
.text ends
end
