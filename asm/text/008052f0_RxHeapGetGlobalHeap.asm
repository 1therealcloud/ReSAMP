.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_c9a6b0:byte
public _RxHeapGetGlobalHeap
.text segment byte public use32 'CODE'
_RxHeapGetGlobalHeap:
mov eax, dword ptr ds:[unk_c9a6b0]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
