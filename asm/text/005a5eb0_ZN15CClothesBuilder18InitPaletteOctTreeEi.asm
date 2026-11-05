.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12COctTreeBase4InitEi:near
extern _ZN8COctTree8InitPoolEPvi:near
extern unk_bc1290:byte
extern unk_c8e4c8:byte
public _ZN15CClothesBuilder18InitPaletteOctTreeEi
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder18InitPaletteOctTreeEi:
push 03C00h
push offset unk_c8e4c8
call near ptr _ZN8COctTree8InitPoolEPvi
mov eax, dword ptr [esp + 0Ch]
add esp, 8
push eax
mov ecx, offset unk_bc1290
call near ptr _ZN12COctTreeBase4InitEi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
