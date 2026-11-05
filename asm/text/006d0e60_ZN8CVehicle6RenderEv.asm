.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN14CCarFXRenderer9RemapDirtEP17CVehicleModelInfoj:near
extern _ZN7CEntity6RenderEv:near
extern __ftol2:near
public _ZN8CVehicle6RenderEv
.text segment byte public use32 'CODE'
_ZN8CVehicle6RenderEv:
push esi
mov esi, ecx
fld dword ptr [esi + 04B0h]
call near ptr __ftol2
and eax, 0Fh
push eax
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
push ecx
call near ptr _ZN14CCarFXRenderer9RemapDirtEP17CVehicleModelInfoj
add esp, 8
mov ecx, esi
pop esi
jmp near ptr _ZN7CEntity6RenderEv
db 090h,090h
.text ends
end
