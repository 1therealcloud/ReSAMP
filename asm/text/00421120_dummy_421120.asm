.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public dummy_421120
public loc_42112f
.text segment byte public use32 'CODE'
dummy_421120:
movsx eax, byte ptr [ecx + 050h]
inc eax
cmp eax, 078h
jl short loc_42112f
mov eax, 078h
loc_42112f:
mov byte ptr [ecx + 050h], al
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
