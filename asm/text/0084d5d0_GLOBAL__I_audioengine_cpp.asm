.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AudioEngine:byte
extern _ZN12CAudioEngineC2Ev:near
extern _atexit:near
extern sub_8563a0:near
public _GLOBAL__I_audioengine_cpp
.text segment byte public use32 'CODE'
_GLOBAL__I_audioengine_cpp:
mov ecx, offset AudioEngine
call near ptr _ZN12CAudioEngineC2Ev
push offset sub_8563a0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
