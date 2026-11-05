.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4F1550:near
public dummy_4D8F70
.text segment byte public use32 'CODE'
dummy_4D8F70:
add ecx, 0E14h
jmp near ptr dummy_4F1550
db 090h,090h,090h,090h,090h
.text ends
end
