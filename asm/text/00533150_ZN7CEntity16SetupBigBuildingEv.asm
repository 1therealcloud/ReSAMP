.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN7CEntity16SetupBigBuildingEv
.text segment byte public use32 'CODE'
_ZN7CEntity16SetupBigBuildingEv:
mov eax, dword ptr [ecx + 01Ch]
and eax, 0FFFFFFFEh
or eax, 010100h
mov dword ptr [ecx + 01Ch], eax
movsx ecx, word ptr [ecx + 022h]
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
or byte ptr [eax + 012h], 020h
ret
db 090h,090h
.text ends
end
