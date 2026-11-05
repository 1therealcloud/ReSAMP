.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c802e8:byte
extern unk_c803d8:byte
public _sub_721120
public loc_721127
public loc_72113b
.text segment byte public use32 'CODE'
_sub_721120:
xor eax, eax
mov ecx, offset unk_c802e8
loc_721127:
cmp byte ptr [ecx], 0
je short loc_72113b
add ecx, 030h
inc eax
cmp ecx, offset unk_c803d8
jl short loc_721127
or eax, 0FFFFFFFFh
loc_72113b:
ret
db 090h,090h,090h,090h
.text ends
end
