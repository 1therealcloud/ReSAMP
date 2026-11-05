.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming5Init2Ev:near
public _ZN10CStreaming4InitEv
.text segment byte public use32 'CODE'
_ZN10CStreaming4InitEv:
jmp near ptr _ZN10CStreaming5Init2Ev
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
