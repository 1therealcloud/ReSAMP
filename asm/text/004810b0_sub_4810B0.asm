.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19ms_disableStreamingE:byte
public _sub_4810B0
.text segment byte public use32 'CODE'
_sub_4810B0:
mov byte ptr ds:[_ZN10CStreaming19ms_disableStreamingE], 1
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
