.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CDarkel6StatusE:byte
public _ZN7CDarkel13FrenzyOnGoingEv
public loc_43d205
.text segment byte public use32 'CODE'
_ZN7CDarkel13FrenzyOnGoingEv:
mov ax, word ptr ds:[_ZN7CDarkel6StatusE]
cmp ax, 1
je short loc_43d205
cmp ax, 4
je short loc_43d205
xor eax, eax
ret
loc_43d205:
mov eax, 1
ret
db 090h,090h,090h,090h,090h
.text ends
end
