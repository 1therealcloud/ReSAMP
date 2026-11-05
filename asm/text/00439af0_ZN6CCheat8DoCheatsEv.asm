.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CCheat16AddToCheatStringEc:near
extern unk_b72f38:byte
extern unk_b731a8:byte
public _ZN6CCheat8DoCheatsEv
public loc_439af3
public loc_439b12
.text segment byte public use32 'CODE'
_ZN6CCheat8DoCheatsEv:
push esi
xor esi, esi
loc_439af3:
cmp word ptr [esi*2 + unk_b731a8], 0
je short loc_439b12
cmp word ptr [esi*2 + unk_b72f38], 0
jne short loc_439b12
push esi
call near ptr _ZN6CCheat16AddToCheatStringEc
add esp, 4
loc_439b12:
inc esi
cmp esi, 0100h
jl short loc_439af3
pop esi
ret
db 090h,090h,090h
.text ends
end
