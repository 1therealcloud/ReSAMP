.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _AnimClose:near
extern _AnimOpen:near
extern _Z22RwEngineRegisterPluginijPFPvS_iiES1_:near
public _Z16RtAnimInitializev
.text segment byte public use32 'CODE'
_Z16RtAnimInitializev:
push offset _AnimClose
push offset _AnimOpen
push 01B7h
push 0
call near ptr _Z22RwEngineRegisterPluginijPFPvS_iiES1_
add esp, 010h
xor ecx, ecx
test eax, eax
setg cl
mov eax, ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
