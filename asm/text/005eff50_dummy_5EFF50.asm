.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4E3F50:near
public dummy_5EFF50
.text segment byte public use32 'CODE'
dummy_5EFF50:
add ecx, 0294h
jmp near ptr dummy_4E3F50
db 090h,090h,090h,090h,090h
.text ends
end
