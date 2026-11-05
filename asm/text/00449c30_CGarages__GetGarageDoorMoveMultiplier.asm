.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern unk_858b1c:byte
public CGarages__GetGarageDoorMoveMultiplier
.text segment byte public use32 'CODE'
CGarages__GetGarageDoorMoveMultiplier:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 014h]
fsub dword ptr [eax + 8]
fsub dword ptr ds:[unk_858b1c]
ret
db 090h,090h,090h,090h,090h
.text ends
end
