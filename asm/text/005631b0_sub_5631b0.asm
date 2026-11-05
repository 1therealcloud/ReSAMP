.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern __vector_destructor:near
extern j__CDoubleLList_sub_552470:near
public sub_5631b0
.text segment byte public use32 'CODE'
sub_5631b0:
push offset j__CDoubleLList_sub_552470
push 3
push 4
push ecx
call near ptr __vector_destructor
ret
.text ends
end
