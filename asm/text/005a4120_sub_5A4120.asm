.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming22ms_streamingBufferSizeE:byte
public _sub_5A4120
.text segment byte public use32 'CODE'
_sub_5A4120:
mov eax, dword ptr ds:[_ZN10CStreaming22ms_streamingBufferSizeE]
shl eax, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
