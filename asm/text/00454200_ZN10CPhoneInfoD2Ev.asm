.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPhoneD2Ev:near
extern __vector_destructor:near
public _ZN10CPhoneInfoD2Ev
.text segment byte public use32 'CODE'
_ZN10CPhoneInfoD2Ev:
push offset _ZN6CPhoneD2Ev
push 032h
push 034h
add ecx, 8
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
