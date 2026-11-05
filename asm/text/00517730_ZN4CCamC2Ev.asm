.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN4CCam4InitEv:near
public _ZN4CCamC2Ev
.text segment byte public use32 'CODE'
_ZN4CCamC2Ev:
push esi
mov esi, ecx
call near ptr _ZN4CCam4InitEv
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
