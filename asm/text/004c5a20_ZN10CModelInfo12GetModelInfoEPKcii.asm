.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN7CKeyGen15GetUppercaseKeyEPKc:near
public _ZN10CModelInfo12GetModelInfoEPKcii
public loc_4c5a40
public loc_4c5a50
public loc_4c5a55
public loc_4c5a57
.text segment byte public use32 'CODE'
_ZN10CModelInfo12GetModelInfoEPKcii:
mov eax, dword ptr [esp + 4]
push esi
push eax
call near ptr _ZN7CKeyGen15GetUppercaseKeyEPKc
mov ecx, dword ptr [esp + 010h]
mov esi, dword ptr [esp + 014h]
add esp, 4
cmp ecx, esi
mov edx, eax
jg short loc_4c5a55
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4c5a40:
mov eax, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
test eax, eax
je short loc_4c5a50
cmp dword ptr [eax + 4], edx
je short loc_4c5a57
loc_4c5a50:
inc ecx
cmp ecx, esi
jle short loc_4c5a40
loc_4c5a55:
xor eax, eax
loc_4c5a57:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
