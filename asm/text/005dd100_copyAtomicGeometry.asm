.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicSetGeometry:near
extern _RpGeometryCreate:near
extern _RpGeometryTriangleGetMaterial:near
extern _RpGeometryTriangleSetMaterial:near
extern _Z16RpGeometryUnlockP10RpGeometry:near
public copyAtomicGeometry_
public loc_5dd191
public loc_5dd1b4
public loc_5dd1d8
.text segment byte public use32 'CODE'
copyAtomicGeometry_:
mov eax, dword ptr [esp + 4]
sub esp, 0Ch
push ebx
mov ebx, dword ptr [eax + 018h]
test byte ptr [ebx + 8], 8
jne near ptr loc_5dd1d8
mov eax, dword ptr [ebx + 010h]
push ebp
push esi
mov esi, dword ptr [ebx + 014h]
push edi
mov edi, dword ptr [ebx + 05Ch]
push 0Dh
push eax
push esi
mov dword ptr [esp + 01Ch], esi
mov dword ptr [esp + 024h], eax
call near ptr _RpGeometryCreate
mov ebp, eax
mov ecx, dword ptr [ebp + 034h]
mov edx, dword ptr [ebp + 05Ch]
mov eax, dword ptr [ebx + 034h]
mov dword ptr [esp + 020h], ecx
lea ecx, [esi + esi*2]
mov esi, dword ptr [edi + 014h]
mov edi, dword ptr [edx + 014h]
shl ecx, 2
mov edx, ecx
shr ecx, 2
rep movsd
mov ecx, edx
mov edx, dword ptr [esp + 024h]
and ecx, 3
rep movsb
mov ecx, dword ptr [esp + 01Ch]
mov edi, dword ptr [esp + 020h]
add ecx, ecx
mov esi, eax
rep movsd
mov eax, dword ptr [ebx + 02Ch]
mov edi, dword ptr [ebp + 02Ch]
lea ecx, [edx + edx*1]
mov esi, eax
add esp, 0Ch
test edx, edx
mov dword ptr [esp + 014h], edi
rep movsd
mov esi, eax
jle short loc_5dd1b4
mov edi, dword ptr [esp + 014h]
sub edi, eax
mov dword ptr [esp + 010h], edx
loc_5dd191:
push esi
push ebx
call near ptr _RpGeometryTriangleGetMaterial
push eax
lea eax, [edi + esi*1]
push eax
push ebp
call near ptr _RpGeometryTriangleSetMaterial
mov eax, dword ptr [esp + 024h]
add esp, 014h
add esi, 8
dec eax
mov dword ptr [esp + 010h], eax
jne short loc_5dd191
loc_5dd1b4:
push ebp
call near ptr _Z16RpGeometryUnlockP10RpGeometry
mov edi, dword ptr [ebp + 8]
mov esi, dword ptr [esp + 024h]
push 1
push ebp
or edi, 2
push esi
mov dword ptr [ebp + 8], edi
call near ptr _RpAtomicSetGeometry
add esp, 010h
pop edi
mov eax, esi
pop esi
pop ebp
loc_5dd1d8:
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h
.text ends
end
