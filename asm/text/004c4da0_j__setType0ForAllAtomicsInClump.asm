.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14GetFirstAtomicP7RpClump:near
public j__setType0ForAllAtomicsInClump
.text segment byte public use32 'CODE'
j__setType0ForAllAtomicsInClump:
jmp near ptr _Z14GetFirstAtomicP7RpClump
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
