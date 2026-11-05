.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CRadar16RadarBlipSpritesE:byte
extern _ZN9CSprite2dC2Ev:near
extern _ZN9CSprite2dD2Ev:near
extern __vector_constructor:near
extern _atexit:near
extern sub_856590:near
public RadarBlipSprites_init
.text segment byte public use32 'CODE'
RadarBlipSprites_init:
push offset _ZN9CSprite2dD2Ev
push offset _ZN9CSprite2dC2Ev
push 040h
push 4
push offset _ZN6CRadar16RadarBlipSpritesE
call near ptr __vector_constructor
push offset sub_856590
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
