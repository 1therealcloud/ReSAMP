.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPhoneC2Ev:near
extern _ZN6CPhoneD2Ev:near
extern __vector_constructor:near
public _ZN10CPhoneInfoC2Ev
.text segment byte public use32 'CODE'
_ZN10CPhoneInfoC2Ev:
push esi
push offset _ZN6CPhoneD2Ev
push offset _ZN6CPhoneC2Ev
push 032h
mov esi, ecx
push 034h
lea eax, [esi + 8]
push eax
call near ptr __vector_constructor
mov eax, esi
pop esi
ret
db 090h,090h
.text ends
end
