.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern aLibpngVersion1_0_12J:byte
public sub_7d3440
.text segment byte public use32 'CODE'
sub_7d3440:
mov eax, offset aLibpngVersion1_0_12J
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
