.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern unk_b6f118:byte
public _ZN16CAtomicModelInfo21GetAtomicFromDistanceEf
public loc_4c44ca
.text segment byte public use32 'CODE'
_ZN16CAtomicModelInfo21GetAtomicFromDistanceEf:
fld dword ptr ds:[unk_b6f118]
fmul dword ptr [ecx + 018h]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 041h
jne short loc_4c44ca
mov eax, dword ptr [ecx + 01Ch]
ret 4
loc_4c44ca:
xor eax, eax
ret 4
db 090h
.text ends
end
