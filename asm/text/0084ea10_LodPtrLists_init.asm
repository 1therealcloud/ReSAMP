.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld15ms_aLodPtrListsE:byte
extern __vector_constructor:near
extern _atexit:near
extern dummy_43E1A0:near
extern dummy_43E3F0:near
extern sub_8564c0:near
public LodPtrLists_init
.text segment byte public use32 'CODE'
LodPtrLists_init:
push offset dummy_43E1A0
push offset dummy_43E3F0
push 0384h
push 4
push offset _ZN6CWorld15ms_aLodPtrListsE
call near ptr __vector_constructor
push offset sub_8564c0
call near ptr _atexit
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
