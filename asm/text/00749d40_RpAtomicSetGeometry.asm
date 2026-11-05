.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorld:near
extern _RpGeometryDestroy:near
extern _Z17_rpGeometryAddRefP10RpGeometry:near
extern _Z20RwFrameUpdateObjectsP7RwFrame:near
public _RpAtomicSetGeometry
public loc_749d5c
public loc_749d6c
public loc_749d9a
public loc_749db7
.text segment byte public use32 'CODE'
_RpAtomicSetGeometry:
push esi
mov esi, dword ptr [esp + 8]
push edi
mov edi, dword ptr [esp + 010h]
cmp edi, dword ptr [esi + 018h]
je short loc_749db7
test edi, edi
je short loc_749d5c
push edi
call near ptr _Z17_rpGeometryAddRefP10RpGeometry
add esp, 4
loc_749d5c:
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_749d6c
push eax
call near ptr _RpGeometryDestroy
add esp, 4
loc_749d6c:
mov al, byte ptr [esp + 014h]
mov dword ptr [esi + 018h], edi
test al, 1
jne short loc_749db7
test edi, edi
je short loc_749d9a
mov eax, dword ptr [edi + 05Ch]
lea ecx, [esi + 01Ch]
add eax, 4
mov edx, dword ptr [eax]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov edx, dword ptr [eax + 8]
mov dword ptr [ecx + 8], edx
mov eax, dword ptr [eax + 0Ch]
mov dword ptr [ecx + 0Ch], eax
loc_749d9a:
mov edi, dword ptr [esi + 4]
test edi, edi
je short loc_749db7
push esi
call near ptr _RpAtomicGetWorld
add esp, 4
test eax, eax
je short loc_749db7
push edi
call near ptr _Z20RwFrameUpdateObjectsP7RwFrame
add esp, 4
loc_749db7:
mov eax, esi
pop edi
pop esi
ret
db 090h,090h,090h,090h
.text ends
end
