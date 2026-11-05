.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CIdleCam4InitEv:near
public _ZN8CIdleCamC2Ev
.text segment byte public use32 'CODE'
_ZN8CIdleCamC2Ev:
push esi
mov esi, ecx
call near ptr _ZN8CIdleCam4InitEv
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
