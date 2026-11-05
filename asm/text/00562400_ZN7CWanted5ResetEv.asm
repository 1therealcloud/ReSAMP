.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN7CWanted10InitialiseEv:near
public _ZN7CWanted5ResetEv
.text segment byte public use32 'CODE'
_ZN7CWanted5ResetEv:
jmp near ptr _ZN7CWanted10InitialiseEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
