.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _RpAtomicGetWorldBoundingSphere:near
extern _RwEngineInstance:byte
extern _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere:near
extern unk_c9259c:byte
extern unk_c925a4:byte
public _RwCameraForAllAtomicsInFrustum
public loc_751838
public loc_75184f
public loc_7518a9
public loc_7518c4
public loc_7518dc
public loc_7518e6
.text segment byte public use32 'CODE'
_RwCameraForAllAtomicsInFrustum:
sub esp, 01Ch
mov eax, dword ptr ds:[unk_c9259c]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
mov edx, dword ptr [eax + ecx*1 + 8]
push esi
inc edx
push edi
mov dword ptr [eax + ecx*1 + 8], edx
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9259c]
mov edx, dword ptr [esp + 030h]
mov ebx, dword ptr [ecx + eax*1 + 8]
mov eax, dword ptr ds:[unk_c925a4]
mov ecx, dword ptr [eax + edx*1]
mov ebp, dword ptr [eax + edx*1 + 8]
mov dword ptr [esp + 010h], ecx
xor ecx, ecx
cmp ebp, ecx
je near ptr loc_7518dc
loc_751838:
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 01Ch], ecx
mov dword ptr [esp + 028h], ecx
mov edi, dword ptr [edx]
add edi, 038h
mov eax, dword ptr [edi]
cmp eax, edi
je short loc_7518c4
loc_75184f:
mov ecx, dword ptr [eax]
mov esi, dword ptr [eax + 8]
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 018h], eax
mov edx, dword ptr [eax]
lea ecx, [esp + 014h]
test esi, esi
mov dword ptr [edx + 4], ecx
lea edx, [esp + 014h]
mov dword ptr [eax], edx
je short loc_7518a9
xor ecx, ecx
mov cx, word ptr [esi + 060h]
cmp ecx, ebx
je short loc_7518a9
mov edx, dword ptr [eax + 8]
push edx
call near ptr _RpAtomicGetWorldBoundingSphere
push eax
mov eax, dword ptr [esp + 038h]
push eax
call near ptr _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere
add esp, 0Ch
test eax, eax
je short loc_7518a9
mov ecx, dword ptr [esp + 038h]
mov word ptr [esi + 060h], bx
push ecx
push esi
call dword ptr [esp + 03Ch]
add esp, 8
test eax, eax
je short loc_7518e6
loc_7518a9:
mov edx, dword ptr [esp + 018h]
mov eax, dword ptr [esp + 014h]
cmp eax, edi
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 014h]
mov ecx, dword ptr [esp + 018h]
mov dword ptr [edx + 4], ecx
jne short loc_75184f
xor ecx, ecx
loc_7518c4:
mov edx, dword ptr [esp + 010h]
dec ebp
add edx, 4
cmp ebp, ecx
mov dword ptr [esp + 010h], edx
jne near ptr loc_751838
mov edx, dword ptr [esp + 030h]
loc_7518dc:
pop edi
pop esi
pop ebp
mov eax, edx
pop ebx
add esp, 01Ch
ret
loc_7518e6:
mov eax, dword ptr [esp + 018h]
mov ecx, dword ptr [esp + 014h]
pop edi
pop esi
mov dword ptr [eax], ecx
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
pop ebp
mov dword ptr [eax + 4], edx
mov eax, dword ptr [esp + 024h]
pop ebx
add esp, 01Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
