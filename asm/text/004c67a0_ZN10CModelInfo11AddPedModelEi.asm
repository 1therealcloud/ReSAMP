.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern pedModels:byte
extern unk_b478fc:byte
public _ZN10CModelInfo11AddPedModelEi
.text segment byte public use32 'CODE'
_ZN10CModelInfo11AddPedModelEi:
mov eax, dword ptr ds:[pedModels]
push esi
mov esi, eax
imul esi, esi, 044h
add esi, offset unk_b478fc
inc eax
mov dword ptr ds:[pedModels], eax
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
