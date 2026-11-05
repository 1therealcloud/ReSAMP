.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
public _ZN11CTagManager5IsTagEPK7CEntity
public loc_49cd22
public loc_49cd26
.text segment byte public use32 'CODE'
_ZN11CTagManager5IsTagEPK7CEntity:
mov eax, dword ptr [esp + 4]
movsx ecx, word ptr [eax + 022h]
push esi
mov esi, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 024h]
cmp eax, 1
jne short loc_49cd26
xor eax, eax
mov ax, word ptr [esi + 012h]
and eax, 07800h
cmp eax, 03000h
jne short loc_49cd22
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 4]
test byte ptr [eax + 013h], 080h
jne short loc_49cd22
mov eax, 1
pop esi
ret
loc_49cd22:
xor eax, eax
pop esi
ret
loc_49cd26:
xor al, al
pop esi
ret
db 090h,090h,090h,090h,090h,090h
.text ends
end
