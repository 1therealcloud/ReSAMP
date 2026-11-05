.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19ms_disableStreamingE:byte
public _sub_4044B0
.text segment byte public use32 'CODE'
_sub_4044B0:
mov al, byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
