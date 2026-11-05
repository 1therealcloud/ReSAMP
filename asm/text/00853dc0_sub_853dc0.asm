.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicle18m_aSpecialColModelE:byte
extern _ZN9CColModelC2Ev:near
extern _ZN9CColModelD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_856a30:near
public sub_853dc0
.text segment byte public use32 'CODE'
sub_853dc0:
push offset _ZN9CColModelD2Ev
push offset _ZN9CColModelC2Ev
push 4
push 030h
push offset _ZN8CVehicle18m_aSpecialColModelE
call near ptr __vector_constructor
push offset sub_856a30
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
