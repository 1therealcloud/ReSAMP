.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern dummy_4E69E0:near
public dummy_5EFFA0
.text segment byte public use32 'CODE'
dummy_5EFFA0:
add ecx, 0294h
jmp near ptr dummy_4E69E0
db 090h,090h,090h,090h,090h
.text ends
end
