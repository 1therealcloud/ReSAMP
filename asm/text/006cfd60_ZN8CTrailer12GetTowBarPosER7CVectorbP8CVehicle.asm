.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZmlRK7CMatrixRK7CVector:near
extern unk_858b8c:byte
extern unk_871c20:byte
public _ZN8CTrailer12GetTowBarPosER7CVectorbP8CVehicle
public loc_6cfd83
.text segment byte public use32 'CODE'
_ZN8CTrailer12GetTowBarPosER7CVectorbP8CVehicle:
mov al, byte ptr [esp + 8]
sub esp, 0Ch
test al, al
jne short loc_6cfd83
mov ax, word ptr [ecx + 022h]
cmp ax, 025Eh
je short loc_6cfd83
cmp ax, 025Fh
je short loc_6cfd83
xor al, al
add esp, 0Ch
ret 0Ch
loc_6cfd83:
push esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [esi], 0
movsx eax, word ptr [ecx + 022h]
mov edx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [edx + 014h]
push esi
fld dword ptr [eax + 4]
fsub dword ptr ds:[unk_871c20]
fstp dword ptr [esi + 4]
fld dword ptr ds:[unk_858b8c]
fsub dword ptr [ecx + 0898h]
fstp dword ptr [esi + 8]
mov ecx, dword ptr [ecx + 014h]
push ecx
lea ecx, [esp + 0Ch]
push ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov edx, dword ptr [eax]
mov dword ptr [esi], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esi + 4], ecx
mov edx, dword ptr [eax + 8]
add esp, 0Ch
mov dword ptr [esi + 8], edx
mov al, 1
pop esi
add esp, 0Ch
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
