.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c71a96:byte
extern unk_c71a9b:byte
extern unk_c71a9c:byte
public _ZN5CFont21SetDropShadowPositionEa
.text segment byte public use32 'CODE'
_ZN5CFont21SetDropShadowPositionEa:
xor al, al
mov byte ptr ds:[unk_c71a9b], al
mov byte ptr ds:[unk_c71a9c], al
mov al, byte ptr [esp + 4]
mov byte ptr ds:[unk_c71a96], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
