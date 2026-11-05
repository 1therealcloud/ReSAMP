.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CTimeModelInfoD2Ev:near
extern __vector_destructor:near
public _ZN6CStoreI14CTimeModelInfoLi169EED2Ev
.text segment byte public use32 'CODE'
_ZN6CStoreI14CTimeModelInfoLi169EED2Ev:
push offset _ZN14CTimeModelInfoD2Ev
push 0A9h
push 024h
add ecx, 4
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
