.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CEscalator9SwitchOffEv:near
extern unk_c6ea20:byte
extern unk_c71420:byte
public _ZN13CMovingThings8ShutdownEv
public loc_717c26
.text segment byte public use32 'CODE'
_ZN13CMovingThings8ShutdownEv:
push esi
mov esi, offset unk_c6ea20
loc_717c26:
lea ecx, [esi - 078h]
call near ptr _ZN10CEscalator9SwitchOffEv
mov byte ptr [esi], 0
add esi, 0150h
cmp esi, offset unk_c71420
jl short loc_717c26
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
