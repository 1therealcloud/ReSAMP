.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN15CTaskSimpleDuck14StartCountDownEhb
public loc_6924db
public loc_6924df
.text segment byte public use32 'CODE'
_ZN15CTaskSimpleDuck14StartCountDownEhb:
mov al, byte ptr [esp + 8]
test al, al
je short loc_6924db
mov al, byte ptr [ecx + 025h]
mov dl, byte ptr [esp + 4]
db 03Ah,0C2h ; cmp al, dl
jb short loc_6924df
mov al, dl
mov byte ptr [ecx + 025h], al
ret 8
loc_6924db:
mov al, byte ptr [esp + 4]
loc_6924df:
mov byte ptr [ecx + 025h], al
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
