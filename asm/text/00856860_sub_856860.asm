.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPedGroup_related__dtor:near
extern _ZN10CPedGroups9ms_groupsE:byte
extern __vector_destructor:near
public sub_856860
.text segment byte public use32 'CODE'
sub_856860:
push offset CPedGroup_related__dtor
push 8
push 02D4h
push offset _ZN10CPedGroups9ms_groupsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
