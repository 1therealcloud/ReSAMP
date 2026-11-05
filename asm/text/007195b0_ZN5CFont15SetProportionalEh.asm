.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a7d:byte
public _ZN5CFont15SetProportionalEh
.text segment byte public use32 'CODE'
_ZN5CFont15SetProportionalEh:
mov al, byte ptr [esp + 4]
mov byte ptr ds:[unk_c71a7d], al
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
