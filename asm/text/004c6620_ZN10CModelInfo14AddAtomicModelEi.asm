.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern atomicModels:byte
extern unk_aae954:byte
public _ZN10CModelInfo14AddAtomicModelEi
.text segment byte public use32 'CODE'
_ZN10CModelInfo14AddAtomicModelEi:
mov eax, dword ptr ds:[atomicModels]
push esi
mov esi, eax
shl esi, 5
add esi, offset unk_aae954
inc eax
mov dword ptr ds:[atomicModels], eax
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 018h]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE], esi
mov eax, esi
pop esi
ret
db 090h,090h,090h
.text ends
end
