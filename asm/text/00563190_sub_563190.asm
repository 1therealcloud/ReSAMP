.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CDoubleLList__ctor_563180:near
extern __vector_constructor:near
extern j__CDoubleLList_sub_552470:near
public sub_563190
.text segment byte public use32 'CODE'
sub_563190:
push esi
push offset j__CDoubleLList_sub_552470
push offset CDoubleLList__ctor_563180
push 3
mov esi, ecx
push 4
push esi
call near ptr __vector_constructor
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h
.text ends
end
