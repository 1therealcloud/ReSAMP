.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern timeModels:byte
extern unk_b1c964:byte
public _ZN10CModelInfo12AddTimeModelEi
.text segment byte public use32 'CODE'
_ZN10CModelInfo12AddTimeModelEi:
mov eax, dword ptr ds:[timeModels]
push esi
lea esi, [eax + eax*8]
inc eax
lea esi, [esi*4 + unk_b1c964]
mov dword ptr ds:[timeModels], eax
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 018h]
mov ecx, dword ptr [esp + 8]
mov dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE], esi
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
