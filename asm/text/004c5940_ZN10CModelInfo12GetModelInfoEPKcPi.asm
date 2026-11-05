.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
extern unk_aae948:byte
public _ZN10CModelInfo12GetModelInfoEPKcPi
public loc_4c5960
public loc_4c5970
public loc_4c5979
public loc_4c5980
public loc_4c5990
public loc_4c5993
public loc_4c5997
public loc_4c59a1
.text segment byte public use32 'CODE'
_ZN10CModelInfo12GetModelInfoEPKcPi:
mov eax, dword ptr [esp + 4]
push esi
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov esi, dword ptr ds:[unk_aae948]
mov ecx, esi
add esp, 4
cmp ecx, 04E20h
mov edx, eax
jge short loc_4c5979
loc_4c5960:
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test eax, eax
je short loc_4c5970
cmp dword ptr [eax + 4], edx
je short loc_4c5997
loc_4c5970:
inc ecx
cmp ecx, 04E20h
jl short loc_4c5960
loc_4c5979:
mov ecx, esi
test ecx, ecx
jl short loc_4c5993
nop
loc_4c5980:
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test eax, eax
je short loc_4c5990
cmp dword ptr [eax + 4], edx
je short loc_4c5997
loc_4c5990:
dec ecx
jns short loc_4c5980
loc_4c5993:
xor eax, eax
pop esi
ret
loc_4c5997:
mov edx, dword ptr [esp + 0Ch]
test edx, edx
je short loc_4c59a1
mov dword ptr [edx], ecx
loc_4c59a1:
mov dword ptr ds:[unk_aae948], ecx
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
