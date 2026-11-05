.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN16CAtomicModelInfo4InitEv:near
public _ZN19CLodAtomicModelInfo4InitEv
.text segment byte public use32 'CODE'
_ZN19CLodAtomicModelInfo4InitEv:
jmp near ptr _ZN16CAtomicModelInfo4InitEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
