.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8COctTree12ShutdownPoolEv:near
public _ZN15CClothesBuilder22ShutdownPaletteOctTreeEv
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder22ShutdownPaletteOctTreeEv:
jmp near ptr _ZN8COctTree12ShutdownPoolEv
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
