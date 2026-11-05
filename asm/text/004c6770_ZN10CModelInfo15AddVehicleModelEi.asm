.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_b1f654:byte
extern vehicleModels:byte
public _ZN10CModelInfo15AddVehicleModelEi
.text segment byte public use32 'CODE'
_ZN10CModelInfo15AddVehicleModelEi:
mov eax, dword ptr ds:[vehicleModels]
push esi
mov esi, eax
imul esi, esi, 0308h
add esi, offset unk_b1f654
inc eax
mov dword ptr ds:[vehicleModels], eax
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 018h]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE], esi
mov eax, esi
pop esi
ret
.text ends
end
