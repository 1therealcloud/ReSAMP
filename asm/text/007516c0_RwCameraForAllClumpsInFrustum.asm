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
extern unk_c925ac:byte
public _RwCameraForAllClumpsInFrustum
public loc_75170c
public loc_751723
public loc_751785
public loc_7517a2
public loc_7517c0
public loc_7517ca
.text segment byte public use32 'CODE'
_RwCameraForAllClumpsInFrustum:
sub esp, 020h
mov eax, dword ptr ds:[unk_c9259c]
mov ecx, dword ptr ds:[_RwEngineInstance]
push ebx
push ebp
push esi
push edi
mov edi, dword ptr [eax + ecx*1 + 8]
mov edx, dword ptr [esp + 034h]
inc edi
mov dword ptr [eax + ecx*1 + 8], edi
mov eax, dword ptr ds:[_RwEngineInstance]
mov ecx, dword ptr ds:[unk_c9259c]
mov ebp, dword ptr [ecx + eax*1 + 8]
mov eax, dword ptr ds:[unk_c925a4]
mov ecx, dword ptr [eax + edx*1]
mov dword ptr [esp + 010h], ecx
mov ecx, dword ptr [eax + edx*1 + 8]
xor eax, eax
mov dword ptr [esp + 014h], ecx
cmp ecx, eax
je near ptr loc_7517c0
loc_75170c:
mov edx, dword ptr [esp + 010h]
mov dword ptr [esp + 020h], eax
mov dword ptr [esp + 02Ch], eax
mov ebx, dword ptr [edx]
add ebx, 038h
mov eax, dword ptr [ebx]
cmp eax, ebx
je short loc_7517a2
loc_751723:
mov ecx, dword ptr [eax + 8]
mov edx, dword ptr [eax]
mov esi, dword ptr [ecx + 03Ch]
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
mov ecx, dword ptr [eax]
lea edx, [esp + 018h]
mov dword ptr [ecx + 4], edx
lea ecx, [esp + 018h]
test esi, esi
mov dword ptr [eax], ecx
je short loc_751785
mov edx, dword ptr ds:[unk_c925ac]
mov ecx, dword ptr [edx + esi*1 + 4]
lea edi, [edx + esi*1 + 4]
cmp ecx, ebp
je short loc_751785
mov eax, dword ptr [eax + 8]
push eax
call near ptr _RpAtomicGetWorldBoundingSphere
mov ecx, dword ptr [esp + 038h]
push eax
push ecx
call near ptr _Z25RwCameraFrustumTestSpherePK8RwCameraPK8RwSphere
add esp, 0Ch
test eax, eax
je short loc_751785
mov edx, dword ptr [esp + 038h]
mov dword ptr [edi], ebp
push edx
push esi
call dword ptr [esi + 028h]
add esp, 8
test eax, eax
je short loc_7517ca
loc_751785:
mov ecx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
cmp eax, ebx
mov dword ptr [ecx], eax
mov ecx, dword ptr [esp + 018h]
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 4], edx
jne short loc_751723
mov ecx, dword ptr [esp + 014h]
loc_7517a2:
mov esi, dword ptr [esp + 010h]
dec ecx
xor eax, eax
add esi, 4
cmp ecx, eax
mov dword ptr [esp + 014h], ecx
mov dword ptr [esp + 010h], esi
jne near ptr loc_75170c
mov edx, dword ptr [esp + 034h]
loc_7517c0:
pop edi
pop esi
pop ebp
mov eax, edx
pop ebx
add esp, 020h
ret
loc_7517ca:
mov edx, dword ptr [esp + 01Ch]
mov eax, dword ptr [esp + 018h]
pop edi
pop esi
mov dword ptr [edx], eax
mov edx, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 014h]
mov eax, dword ptr [esp + 02Ch]
pop ebp
mov dword ptr [edx + 4], ecx
pop ebx
add esp, 020h
ret
db 090h,090h,090h,090h,090h
.text ends
end
