.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14FxMemoryPool_c6GetMemEii:near
extern fZero:byte
extern unk_a9af2c:byte
public _ZN12FxSystemBP_c17SetBoundingSphereEP5RwV3df
public loc_4aa236
public loc_4aa238
public loc_4aa259
.text segment byte public use32 'CODE'
_ZN12FxSystemBP_c17SetBoundingSphereEP5RwV3df:
push esi
mov esi, ecx
mov eax, dword ptr [esi + 020h]
test eax, eax
jne short loc_4aa259
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_4aa259
push 4
push 014h
mov ecx, offset unk_a9af2c
call near ptr _ZN14FxMemoryPool_c6GetMemEii
test eax, eax
je short loc_4aa236
mov dword ptr [eax + 010h], 0
jmp short loc_4aa238
loc_4aa236:
xor eax, eax
loc_4aa238:
mov ecx, dword ptr [esp + 8]
mov dword ptr [esi + 020h], eax
mov edx, dword ptr [ecx]
mov dword ptr [eax], edx
mov edx, dword ptr [ecx + 4]
mov dword ptr [eax + 4], edx
mov ecx, dword ptr [ecx + 8]
mov dword ptr [eax + 8], ecx
mov edx, dword ptr [esi + 020h]
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [edx + 0Ch], eax
loc_4aa259:
pop esi
ret 8
db 090h,090h,090h
.text ends
end
