.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN15CPedClothesDescC2Ev:near
extern _savedPlayerShoppingItems:byte
public unknown_libname_129
.text segment byte public use32 'CODE'
unknown_libname_129:
mov ecx, offset _savedPlayerShoppingItems
jmp near ptr _ZN15CPedClothesDescC2Ev
db 090h,090h,090h,090h,090h,090h
.text ends
end
