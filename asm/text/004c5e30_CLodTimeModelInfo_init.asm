.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN17CLodTimeModelInfoC2Ev:near
extern _ZN17CLodTimeModelInfoD2Ev:near
extern __vector_constructor:near
public CLodTimeModelInfo_init
.text segment byte public use32 'CODE'
CLodTimeModelInfo_init:
push esi
push offset _ZN17CLodTimeModelInfoD2Ev
push offset _ZN17CLodTimeModelInfoC2Ev
push 1
mov esi, ecx
push 028h
lea eax, [esi + 4]
push eax
call near ptr __vector_constructor
mov dword ptr [esi], 0
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
