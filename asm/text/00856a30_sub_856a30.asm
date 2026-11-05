.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CVehicle18m_aSpecialColModelE:byte
extern _ZN9CColModelD2Ev:near
extern __vector_destructor:near
public sub_856a30
.text segment byte public use32 'CODE'
sub_856a30:
push offset _ZN9CColModelD2Ev
push 4
push 030h
push offset _ZN8CVehicle18m_aSpecialColModelE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
