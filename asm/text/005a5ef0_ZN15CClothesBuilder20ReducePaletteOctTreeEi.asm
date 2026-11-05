.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN12COctTreeBase14ReduceBranchesEi:near
extern unk_bc1290:byte
public _ZN15CClothesBuilder20ReducePaletteOctTreeEi
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder20ReducePaletteOctTreeEi:
mov eax, dword ptr [esp + 4]
push eax
mov ecx, offset unk_bc1290
call near ptr _ZN12COctTreeBase14ReduceBranchesEi
ret
.text ends
end
