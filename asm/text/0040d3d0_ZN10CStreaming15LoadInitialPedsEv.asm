.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN10CStreaming15StreamCopModelsEi:near
public _ZN10CStreaming15LoadInitialPedsEv
.text segment byte public use32 'CODE'
_ZN10CStreaming15LoadInitialPedsEv:
push 2
push 7
call near ptr _ZN10CStreaming12RequestModelEii
push 1
call near ptr _ZN10CStreaming15StreamCopModelsEi
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
