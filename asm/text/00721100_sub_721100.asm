.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c802e8:byte
extern unk_c803d8:byte
public _sub_721100
public loc_721105
.text segment byte public use32 'CODE'
_sub_721100:
mov eax, offset unk_c802e8
loc_721105:
mov byte ptr [eax], 0
add eax, 030h
cmp eax, offset unk_c803d8
jl short loc_721105
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
