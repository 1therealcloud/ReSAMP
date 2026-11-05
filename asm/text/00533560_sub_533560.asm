.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z14TransformPointR5RwV3dRK16CSimpleTransformRKS_:near
extern _ZmlRK7CMatrixRK7CVector:near
public sub_533560
public loc_5335a4
public loc_5335bb
.text segment byte public use32 'CODE'
sub_533560:
mov eax, dword ptr [ecx + 014h]
sub esp, 024h
test eax, eax
je short loc_5335a4
mov ecx, dword ptr [esp + 02Ch]
mov edx, dword ptr [ecx]
mov dword ptr [esp + 0Ch], edx
mov edx, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [esp + 010h], edx
lea edx, [esp + 0Ch]
push edx
push eax
lea eax, [esp + 020h]
push eax
mov dword ptr [esp + 020h], ecx
call near ptr _ZmlRK7CMatrixRK7CVector
mov ecx, dword ptr [eax]
mov dword ptr [esp + 0Ch], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esp + 010h], edx
mov eax, dword ptr [eax + 8]
jmp short loc_5335bb
loc_5335a4:
mov eax, dword ptr [esp + 02Ch]
push eax
add ecx, 4
push ecx
lea ecx, [esp + 8]
push ecx
call near ptr _Z14TransformPointR5RwV3dRK16CSimpleTransformRKS_
mov eax, dword ptr [esp + 014h]
loc_5335bb:
mov ecx, dword ptr [esp + 034h]
add esp, 0Ch
push esi
mov esi, dword ptr [esp + 4]
mov edx, ecx
mov dword ptr [edx], esi
mov esi, dword ptr [esp + 8]
mov dword ptr [edx + 4], esi
mov dword ptr [edx + 8], eax
mov eax, ecx
pop esi
add esp, 024h
ret 8
db 090h,090h
.text ends
end
