.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN22CInformGroupEventQueue5FlushEv:near
public _ZN22CInformGroupEventQueue4InitEv
.text segment byte public use32 'CODE'
_ZN22CInformGroupEventQueue4InitEv:
jmp near ptr _ZN22CInformGroupEventQueue5FlushEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
