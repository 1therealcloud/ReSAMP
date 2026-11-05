.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _sub_611450
public loc_61146b
.text segment byte public use32 'CODE'
_sub_611450:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 028h]
cmp eax, 6
jl short loc_61146b
cmp eax, 016h
jg short loc_61146b
xor al, al
ret
loc_61146b:
mov al, 1
ret
db 090h,090h
.text ends
end
