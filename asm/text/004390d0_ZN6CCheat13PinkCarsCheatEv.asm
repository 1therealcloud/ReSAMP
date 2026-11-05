.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_969150:byte
extern unk_969151:byte
public _ZN6CCheat13PinkCarsCheatEv
public loc_4390ea
.text segment byte public use32 'CODE'
_ZN6CCheat13PinkCarsCheatEv:
mov al, byte ptr ds:[unk_969150]
test al, al
sete al
test al, al
mov byte ptr ds:[unk_969150], al
je short loc_4390ea
mov byte ptr ds:[unk_969151], 0
loc_4390ea:
ret
db 090h,090h,090h,090h,090h
.text ends
end
