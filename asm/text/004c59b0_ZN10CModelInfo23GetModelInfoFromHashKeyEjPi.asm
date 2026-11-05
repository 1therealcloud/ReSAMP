.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN10CModelInfo23GetModelInfoFromHashKeyEjPi
public loc_4c59c0
public loc_4c59d0
public loc_4c59db
public loc_4c59dc
.text segment byte public use32 'CODE'
_ZN10CModelInfo23GetModelInfoFromHashKeyEjPi:
mov edx, dword ptr [esp + 4]
xor ecx, ecx
jmp short loc_4c59c0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
nop
loc_4c59c0:
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test eax, eax
je short loc_4c59d0
cmp dword ptr [eax + 4], edx
je short loc_4c59dc
loc_4c59d0:
inc ecx
cmp ecx, 04E20h
jl short loc_4c59c0
xor eax, eax
loc_4c59db:
ret
loc_4c59dc:
mov edx, dword ptr [esp + 8]
test edx, edx
je short loc_4c59db
mov dword ptr [edx], ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
