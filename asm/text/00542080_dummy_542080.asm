.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CEntryInfoList5FlushEv:near
public dummy_542080
.text segment byte public use32 'CODE'
dummy_542080:
jmp near ptr _ZN14CEntryInfoList5FlushEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
