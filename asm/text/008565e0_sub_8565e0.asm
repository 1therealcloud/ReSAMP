.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CLoadingScreen11m_aSplashesE:byte
extern _ZN9CSprite2dD2Ev:near
extern __vector_destructor:near
public sub_8565e0
.text segment byte public use32 'CODE'
sub_8565e0:
push offset _ZN9CSprite2dD2Ev
push 7
push 4
push offset _ZN14CLoadingScreen11m_aSplashesE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
