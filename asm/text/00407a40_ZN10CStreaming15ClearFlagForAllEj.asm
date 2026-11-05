.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_8e4cc6:byte
extern unk_9654b6:byte
public _ZN10CStreaming15ClearFlagForAllEj
public loc_407a50
.text segment byte public use32 'CODE'
_ZN10CStreaming15ClearFlagForAllEj:
mov cl, byte ptr [esp + 4]
not cl
mov eax, offset unk_8e4cc6
jmp short loc_407a50
nop
nop
nop
loc_407a50:
and byte ptr [eax], cl
add eax, 014h
cmp eax, offset unk_9654b6
jl short loc_407a50
ret
db 090h,090h,090h
.text ends
end
