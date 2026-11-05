.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _GetPrimaryLen
public loc_830814
public loc_830821
public loc_83082b
public loc_83082e
.text segment byte public use32 'CODE'
_GetPrimaryLen:
xor eax, eax
loc_830814:
mov cl, byte ptr [edx]
inc edx
cmp cl, 041h
jl short loc_830821
cmp cl, 05Ah
jle short loc_83082b
loc_830821:
cmp cl, 061h
jl short loc_83082e
cmp cl, 07Ah
jg short loc_83082e
loc_83082b:
inc eax
jmp short loc_830814
loc_83082e:
ret
.text ends
end
