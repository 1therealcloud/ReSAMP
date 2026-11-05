.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
public _ZNK9CPhysical12GetBoundRectEv
.text segment byte public use32 'CODE'
_ZNK9CPhysical12GetBoundRectEv:
sub esp, 01Ch
push esi
lea eax, [esp + 4]
push eax
mov esi, ecx
call near ptr _ZNK7CEntity14GetBoundCentreEv
movsx ecx, word ptr [esi + 022h]
mov edx, dword ptr [ecx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
pop esi
fld dword ptr [eax + 024h]
mov eax, dword ptr [esp + 020h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
mov ecx, eax
fsub st(0), st(1)
fstp dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 0Ch]
fld dword ptr [esp + 4]
mov dword ptr [ecx], edx
fsub st(0), st(1)
fstp dword ptr [esp + 018h]
db 0D9h,044h,024h,00h ; fld dword ptr [esp]
fadd st(0), st(1)
fstp dword ptr [esp + 014h]
fld dword ptr [esp + 4]
fadd st(0), st(1)
fstp dword ptr [esp + 010h]
mov edx, dword ptr [esp + 010h]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [esp + 014h]
fstp st(0)
mov dword ptr [ecx + 8], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [ecx + 0Ch], edx
add esp, 01Ch
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
