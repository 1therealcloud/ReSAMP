.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CPad10UpdatePadsEv:near
public _ZN4CPad16FixPadsAfterSaveEv
.text segment byte public use32 'CODE'
_ZN4CPad16FixPadsAfterSaveEv:
jmp near ptr _ZN4CPad10UpdatePadsEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
