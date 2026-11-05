.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESoundD2Ev:near
extern __vector_constructor:near
extern dummy_446FE0:near
public sub_4efd30
.text segment byte public use32 'CODE'
sub_4efd30:
push esi
push offset _ZN8CAESoundD2Ev
push offset dummy_446FE0
push 012Ch
mov esi, ecx
push 074h
lea eax, [esi + 4]
push eax
call near ptr __vector_constructor
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
