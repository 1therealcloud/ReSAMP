.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTextDrawer__constructor:near
extern CTextDrawer__destructor:near
extern _ZN11CTheScripts14IntroTextLinesE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856190:near
public IntroTextLines_init
.text segment byte public use32 'CODE'
IntroTextLines_init:
push offset CTextDrawer__destructor
push offset CTextDrawer__constructor
push 060h
push 044h
push offset _ZN11CTheScripts14IntroTextLinesE
call near ptr __vector_constructor
push offset sub_856190
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
