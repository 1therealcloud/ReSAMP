.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN21COnscreenCounterEntry11SetColourIDEh
.text segment byte public use32 'CODE'
_ZN21COnscreenCounterEntry11SetColourIDEh:
mov al, byte ptr [esp + 4]
mov byte ptr [ecx + 040h], al
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
