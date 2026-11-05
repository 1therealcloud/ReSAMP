.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_969570:byte
extern unk_969571:byte
extern unk_969a20:byte
public _sub_43AA10
public loc_43aa17
public loc_43aa2b
.text segment byte public use32 'CODE'
_sub_43AA10:
xor eax, eax
mov ecx, offset unk_969570
loc_43aa17:
cmp byte ptr [ecx], 0
je short loc_43aa2b
add ecx, 018h
inc eax
cmp ecx, offset unk_969a20
jl short loc_43aa17
xor eax, eax
ret
loc_43aa2b:
lea ecx, [eax + eax*2]
shl ecx, 3
mov byte ptr [ecx + unk_969570], 058h
mov byte ptr [ecx + unk_969571], 0
ret
.text ends
end
