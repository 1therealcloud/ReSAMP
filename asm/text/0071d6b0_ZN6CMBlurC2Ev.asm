.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CMBlur12pFrontBufferEv:byte
public _ZN6CMBlurC2Ev
.text segment byte public use32 'CODE'
_ZN6CMBlurC2Ev:
mov eax, ecx
mov dword ptr ds:[_ZN6CMBlur12pFrontBufferEv], 0
ret
db 090h,090h,090h
.text ends
end
