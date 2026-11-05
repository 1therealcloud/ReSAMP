.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern TheCamera:byte
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN10CStreaming16ms_aInfoForModelE:byte
extern _ZN10CStreaming17ms_vehiclesLoadedE:byte
extern _ZN10CStreaming19RemoveLoadedVehicleEv:near
extern _ZN10CStreaming29DeleteLeastUsedEntityRwObjectEbj:near
extern _ZN14CStreamingInfo13ms_pArrayBaseE:byte
extern _ZN15CLoadedCarGroup12CountMembersEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN7CCamera21CalculateGroundHeightEj:near
extern _getTexDictionaryUsageCount:near
extern _ifpFileGetUsageCount:near
extern sub_407ad0:near
extern sub_409a90:near
extern sub_40b340:near
extern unk_858b40:byte
extern unk_8e4bb0:byte
extern unk_8e4c5c:byte
extern unk_8e4c60:byte
extern unk_9654bd:byte
extern unk_a47b64:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN10CStreaming20RemoveLeastUsedModelEj
public loc_40cfe6
public loc_40cff5
public loc_40d010
public loc_40d041
public loc_40d055
public loc_40d074
public loc_40d0b5
public loc_40d0fa
public loc_40d11b
public loc_40d129
public loc_40d137
public loc_40d143
public loc_40d154
public loc_40d18a
public loc_40d1a5
public loc_40d1d6
public loc_40d1fc
public loc_40d205
public loc_40d23a
public loc_40d243
public loc_40d254
public loc_40d25a
public loc_40d260
public loc_40d269
.text segment byte public use32 'CODE'
_ZN10CStreaming20RemoveLeastUsedModelEj:
mov eax, dword ptr ds:[unk_8e4c5c]
mov ax, word ptr [eax + 2]
db 066h,03Dh,0FFh,0FFh ; cmp ax, 0xffff
push ebx
push esi
push edi
jne short loc_40cfe6
xor edi, edi
jmp short loc_40cff5
loc_40cfe6:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, ax
lea ecx, [eax + eax*4]
lea edi, [edx + ecx*4]
loc_40cff5:
cmp edi, dword ptr ds:[unk_8e4c60]
mov ebx, dword ptr [esp + 010h]
je near ptr loc_40d143
jmp short loc_40d010
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
mov edi, edi
loc_40d010:
mov ecx, edi
sub ecx, offset _ZN10CStreaming16ms_aInfoForModelE
mov eax, 066666667h
imul ecx
sar edx, 3
mov eax, edx
shr eax, 01Fh
add edx, eax
test byte ptr [edi + 6], bl
mov esi, edx
je short loc_40d055
mov di, word ptr [edi + 2]
cmp di, -1
jne short loc_40d041
xor edi, edi
jmp near ptr loc_40d137
loc_40d041:
mov edx, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
movsx eax, di
lea ecx, [eax + eax*4]
lea edi, [edx + ecx*4]
jmp near ptr loc_40d137
loc_40d055:
cmp esi, 04E20h
jge short loc_40d074
mov eax, dword ptr [esi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
cmp word ptr [eax + 8], 0
je near ptr loc_40d260
jmp near ptr loc_40d11b
loc_40d074:
cmp esi, 061A8h
jge short loc_40d0b5
sub esi, 04E20h
push esi
call near ptr _getTexDictionaryUsageCount
add esp, 4
test eax, eax
jne near ptr loc_40d11b
push esi
call near ptr sub_409a90
add esp, 4
test al, al
jne short loc_40d11b
add esi, 04E20h
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
pop edi
pop esi
mov al, 1
pop ebx
ret
loc_40d0b5:
cmp esi, 063E7h
jl short loc_40d0fa
cmp esi, 0649Bh
jge short loc_40d0fa
sub esi, 063E7h
push esi
call near ptr _ifpFileGetUsageCount
add esp, 4
test eax, eax
jne short loc_40d11b
push esi
call near ptr sub_407ad0
add esp, 4
test al, al
jne short loc_40d11b
add esi, 063E7h
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
pop edi
pop esi
mov al, 1
pop ebx
ret
loc_40d0fa:
cmp esi, 06676h
jl short loc_40d11b
sub esi, 06676h
mov ecx, esi
shl ecx, 5
mov al, byte ptr [ecx + unk_a47b64]
test al, al
je near ptr loc_40d25a
loc_40d11b:
mov di, word ptr [edi + 2]
cmp di, -1
jne short loc_40d129
xor edi, edi
jmp short loc_40d137
loc_40d129:
movsx eax, di
lea edx, [eax + eax*4]
mov eax, dword ptr ds:[_ZN14CStreamingInfo13ms_pArrayBaseE]
lea edi, [eax + edx*4]
loc_40d137:
cmp edi, dword ptr ds:[unk_8e4c60]
jne near ptr loc_40d010
loc_40d143:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
lea esi, [eax + 030h]
jne short loc_40d154
mov esi, offset unk_b6f02c
loc_40d154:
push 0
mov ecx, offset TheCamera
call near ptr _ZN7CCamera21CalculateGroundHeightEj
fsubr dword ptr [esi + 8]
mov esi, 4
fcomp dword ptr ds:[unk_858b40]
fnstsw ax
test ah, 041h
jne short loc_40d1a5
cmp dword ptr ds:[unk_8e4bb0], esi
jle short loc_40d18a
call near ptr sub_40b340
test al, al
jne near ptr loc_40d269
loc_40d18a:
mov ecx, offset _ZN10CStreaming17ms_vehiclesLoadedE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, esi
jle short loc_40d1a5
call near ptr _ZN10CStreaming19RemoveLoadedVehicleEv
test al, al
jne near ptr loc_40d269
loc_40d1a5:
mov al, byte ptr ds:[unk_9654bd]
test al, al
jne short loc_40d205
push ebx
push 0
call near ptr _ZN10CStreaming29DeleteLeastUsedEntityRwObjectEbj
add esp, 8
test al, al
jne near ptr loc_40d269
cmp dword ptr ds:[unk_8e4bb0], esi
jle short loc_40d1d6
call near ptr sub_40b340
test al, al
jne near ptr loc_40d269
loc_40d1d6:
mov ecx, offset _ZN10CStreaming17ms_vehiclesLoadedE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, 7
jg short loc_40d1fc
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je short loc_40d205
mov ecx, offset _ZN10CStreaming17ms_vehiclesLoadedE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, esi
jle short loc_40d205
loc_40d1fc:
call near ptr _ZN10CStreaming19RemoveLoadedVehicleEv
test al, al
jne short loc_40d269
loc_40d205:
push ebx
push 1
call near ptr _ZN10CStreaming29DeleteLeastUsedEntityRwObjectEbj
add esp, 8
test al, al
jne short loc_40d269
mov ecx, offset _ZN10CStreaming17ms_vehiclesLoadedE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, 7
jg short loc_40d23a
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je short loc_40d243
mov ecx, offset _ZN10CStreaming17ms_vehiclesLoadedE
call near ptr _ZN15CLoadedCarGroup12CountMembersEv
cmp eax, esi
jle short loc_40d243
loc_40d23a:
call near ptr _ZN10CStreaming19RemoveLoadedVehicleEv
test al, al
jne short loc_40d269
loc_40d243:
cmp dword ptr ds:[unk_8e4bb0], esi
jle short loc_40d254
call near ptr sub_40b340
test al, al
jne short loc_40d269
loc_40d254:
pop edi
pop esi
xor al, al
pop ebx
ret
loc_40d25a:
add esi, 06676h
loc_40d260:
push esi
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_40d269:
pop edi
pop esi
mov al, 1
pop ebx
ret
db 090h
.text ends
end
