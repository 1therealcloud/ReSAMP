.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12COctTreeBase11FillPaletteEPh:near
extern unk_bc1290:byte
public _ZN15CClothesBuilder11FillPaletteEP6RwRGBA
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder11FillPaletteEP6RwRGBA:
mov eax, dword ptr [esp + 4]
push eax
mov ecx, offset unk_bc1290
call near ptr _ZN12COctTreeBase11FillPaletteEPh
ret
.text ends
end
