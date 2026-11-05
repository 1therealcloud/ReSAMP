.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpClumpForAllCameras:near
extern _RpClumpForAllLights:near
extern _WorldRemoveClumpAtomic:near
extern _WorldRemoveClumpCamera:near
extern _WorldRemoveClumpLight:near
extern _Z10RwErrorSetP7RwError:near
extern _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_:near
extern _Z8_rwerroriz:near
extern unk_c925ac:byte
public _RpWorldRemoveClump
public loc_75148f
public loc_7514d8
.text segment byte public use32 'CODE'
_RpWorldRemoveClump:
mov eax, dword ptr ds:[unk_c925ac]
sub esp, 8
push ebx
push esi
mov esi, dword ptr [esp + 018h]
lea ebx, [eax + esi*1]
mov eax, dword ptr [eax + esi*1]
test eax, eax
je short loc_7514d8
push edi
mov edi, dword ptr [eax + 024h]
dec edi
mov dword ptr [eax + 024h], edi
mov ecx, dword ptr [ebx]
lea eax, [esi + 020h]
cmp eax, dword ptr [ecx + 028h]
jne short loc_75148f
mov edx, dword ptr [eax]
mov dword ptr [ecx + 028h], edx
loc_75148f:
mov ecx, dword ptr [esi + 024h]
mov edx, dword ptr [eax]
mov edi, dword ptr [esp + 018h]
mov dword ptr [ecx], edx
mov eax, dword ptr [eax]
mov ecx, dword ptr [esi + 024h]
push edi
push offset _WorldRemoveClumpAtomic
push esi
mov dword ptr [eax + 4], ecx
call near ptr _Z20RpClumpForAllAtomicsP7RpClumpPFP8RpAtomicS2_PvES3_
push edi
push offset _WorldRemoveClumpLight
push esi
call near ptr _RpClumpForAllLights
push edi
push offset _WorldRemoveClumpCamera
push esi
call near ptr _RpClumpForAllCameras
add esp, 024h
mov eax, edi
mov dword ptr [ebx], 0
pop edi
pop esi
pop ebx
add esp, 8
ret
loc_7514d8:
push 4
mov dword ptr [esp + 0Ch], 2
call near ptr _Z8_rwerroriz
lea edx, [esp + 0Ch]
mov dword ptr [esp + 010h], eax
push edx
call near ptr _Z10RwErrorSetP7RwError
add esp, 8
xor eax, eax
pop esi
pop ebx
add esp, 8
ret
.text ends
end
