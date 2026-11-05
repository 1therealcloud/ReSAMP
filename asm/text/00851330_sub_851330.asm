.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedGroup_related__ctor:near
extern CPedGroup_related__dtor:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern __vector_constructor:near
extern _atexit:near
extern sub_856860:near
public sub_851330
.text segment byte public use32 'CODE'
sub_851330:
push offset CPedGroup_related__dtor
push offset CPedGroup_related__ctor
push 8
push 02D4h
push offset _ZN10CPedGroups9ms_groupsE
call near ptr __vector_constructor
push offset sub_856860
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
