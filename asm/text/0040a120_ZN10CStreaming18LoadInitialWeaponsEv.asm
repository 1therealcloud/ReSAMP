.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
public _ZN10CStreaming18LoadInitialWeaponsEv
.text segment byte public use32 'CODE'
_ZN10CStreaming18LoadInitialWeaponsEv:
push 2
push 015Ah
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 014Eh
call near ptr _ZN10CStreaming12RequestModelEii
push 2
push 0159h
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 018h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
