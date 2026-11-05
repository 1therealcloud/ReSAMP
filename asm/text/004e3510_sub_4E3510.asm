.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming21ms_numModelsRequestedE:byte
public _sub_4E3510
.text segment byte public use32 'CODE'
_sub_4E3510:
mov eax, dword ptr ds:[_ZN10CStreaming21ms_numModelsRequestedE]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
