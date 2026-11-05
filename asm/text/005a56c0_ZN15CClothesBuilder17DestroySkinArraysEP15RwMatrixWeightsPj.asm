.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZdlPv:near
public _ZN15CClothesBuilder17DestroySkinArraysEP15RwMatrixWeightsPj
.text segment byte public use32 'CODE'
_ZN15CClothesBuilder17DestroySkinArraysEP15RwMatrixWeightsPj:
mov eax, dword ptr [esp + 4]
push eax
call near ptr _ZdlPv
mov ecx, dword ptr [esp + 0Ch]
push ecx
call near ptr _ZdlPv
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
