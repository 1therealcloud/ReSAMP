.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CLodTimeModelInfoD2Ev:near
extern __vector_destructor:near
public _ZN6CStoreI17CLodTimeModelInfoLi1EED2Ev
.text segment byte public use32 'CODE'
_ZN6CStoreI17CLodTimeModelInfoLi1EED2Ev:
push offset _ZN17CLodTimeModelInfoD2Ev
push 1
push 028h
add ecx, 4
push ecx
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
