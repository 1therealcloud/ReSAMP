.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _LcidFromHexString
public loc_8307e1
public loc_8307f1
public loc_8307fe
public loc_83080b
.text segment byte public use32 'CODE'
_LcidFromHexString:
xor eax, eax
jmp short loc_83080b
loc_8307e1:
inc edx
cmp cl, 061h
jl short loc_8307f1
cmp cl, 066h
jg short loc_8307f1
add cl, 0D9h
jmp short loc_8307fe
loc_8307f1:
cmp cl, 041h
jl short loc_8307fe
cmp cl, 046h
jg short loc_8307fe
add cl, 0F9h
loc_8307fe:
add eax, 0FFFFFFDh
movsx ecx, cl
shl eax, 4
add eax, ecx
loc_83080b:
mov cl, byte ptr [edx]
test cl, cl
jne short loc_8307e1
ret
.text ends
end
