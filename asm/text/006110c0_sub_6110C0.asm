.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _sub_6110C0
public loc_6110db
.text segment byte public use32 'CODE'
_sub_6110C0:
mov eax, dword ptr [esp + 4]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 028h]
cmp eax, 011h
jl short loc_6110db
cmp eax, 016h
jg short loc_6110db
xor al, al
ret
loc_6110db:
mov al, 1
ret
db 090h,090h
.text ends
end
