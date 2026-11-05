.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld15ms_aLodPtrListsE:byte
extern __vector_destructor:near
extern dummy_43E1A0:near
public sub_8564c0
.text segment byte public use32 'CODE'
sub_8564c0:
push offset dummy_43E1A0
push 0384h
push 4
push offset _ZN6CWorld15ms_aLodPtrListsE
call near ptr __vector_destructor
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
