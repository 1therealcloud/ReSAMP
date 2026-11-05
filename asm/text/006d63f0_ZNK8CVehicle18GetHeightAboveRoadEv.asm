.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fMinusOne:byte
public _ZNK8CVehicle18GetHeightAboveRoadEv
.text segment byte public use32 'CODE'
_ZNK8CVehicle18GetHeightAboveRoadEv:
movsx eax, word ptr [ecx + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [ecx + 014h]
fld dword ptr [edx + 8]
fmul dword ptr ds:[fMinusOne]
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
