.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CTextDrawer__destructor:near
extern _ZN11CTheScripts14IntroTextLinesE:byte
extern __vector_destructor:near
public sub_856190
.text segment byte public use32 'CODE'
sub_856190:
push offset CTextDrawer__destructor
push 060h
push 044h
push offset _ZN11CTheScripts14IntroTextLinesE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
