.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z24RwEngineGetNumVideoModesv:near
public j__RwEngineGetNumVideoModes
.text segment byte public use32 'CODE'
j__RwEngineGetNumVideoModes:
jmp near ptr _Z24RwEngineGetNumVideoModesv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
