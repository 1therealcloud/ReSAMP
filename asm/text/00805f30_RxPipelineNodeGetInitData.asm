.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _RxPipelineNodeGetInitData
.text segment byte public use32 'CODE'
_RxPipelineNodeGetInitData:
mov eax, dword ptr [esp + 4]
mov eax, dword ptr [eax + 020h]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
