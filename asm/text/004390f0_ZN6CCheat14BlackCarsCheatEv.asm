.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_969150:byte
extern unk_969151:byte
public _ZN6CCheat14BlackCarsCheatEv
public loc_43910a
.text segment byte public use32 'CODE'
_ZN6CCheat14BlackCarsCheatEv:
mov al, byte ptr ds:[unk_969151]
test al, al
sete al
test al, al
mov byte ptr ds:[unk_969151], al
je short loc_43910a
mov byte ptr ds:[unk_969150], 0
loc_43910a:
ret
db 090h,090h,090h,090h,090h
.text ends
end
