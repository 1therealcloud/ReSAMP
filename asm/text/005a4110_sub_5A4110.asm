.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming19ms_pStreamingBufferE:byte
public _sub_5A4110
.text segment byte public use32 'CODE'
_sub_5A4110:
mov eax, dword ptr ds:[_ZN10CStreaming19ms_pStreamingBufferE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
