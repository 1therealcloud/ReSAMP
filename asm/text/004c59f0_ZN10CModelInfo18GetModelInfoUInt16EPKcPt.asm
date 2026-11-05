.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo12GetModelInfoEPKcPi:near
public _ZN10CModelInfo18GetModelInfoUInt16EPKcPt
public loc_4c5a1b
.text segment byte public use32 'CODE'
_ZN10CModelInfo18GetModelInfoUInt16EPKcPt:
push ecx
mov ecx, dword ptr [esp + 8]
db 08Dh,044h,024h,00h ; lea eax, [esp]
push eax
push ecx
mov dword ptr [esp + 8], 0
call near ptr _ZN10CModelInfo12GetModelInfoEPKcPi
mov ecx, dword ptr [esp + 014h]
add esp, 8
test ecx, ecx
je short loc_4c5a1b
db 066h,08Bh,054h,024h,00h ; mov dx, word ptr [esp]
mov word ptr [ecx], dx
loc_4c5a1b:
pop ecx
ret
db 090h,090h,090h
.text ends
end
