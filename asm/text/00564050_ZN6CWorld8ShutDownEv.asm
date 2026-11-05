.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN14CPlayerPedData14DeAllocateDataEv:near
extern _ZN18CPtrListDoubleLink5FlushEv:near
extern _ZN18CPtrListSingleLink5FlushEv:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld15ms_aLodPtrListsE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN6CWorld23ms_listMovingEntityPtrsE:byte
extern _ZN6CWorld29ms_listObjectsWithControlCodeE:byte
extern _ZN9CIplStore8ShutdownEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern aBuildingOverla:byte
extern aDummyOverlapLi:byte
extern aObjectOverlapL:byte
extern aPedOverlapList:byte
extern aVehicleOverlap:byte
extern gString:byte
extern sprintf:near
extern unk_b7cd9c:byte
extern unk_b992c0:byte
extern unk_b99ec0:byte
public _ZN6CWorld8ShutDownEv
public loc_564060
public loc_564067
public loc_564087
public loc_564093
public loc_564099
public loc_5640b0
public loc_5640b7
public loc_5640d7
public loc_5640e3
public loc_5640e9
public loc_5640f0
public loc_564110
public loc_56411c
public loc_564122
public loc_564130
public loc_564150
public loc_56415c
public loc_564162
public loc_564180
public loc_564186
public loc_5641a6
public loc_5641b2
public loc_5641bc
public loc_5641c6
public loc_5641e6
public loc_5641f2
public loc_5641fc
public loc_564224
public loc_56424e
public loc_56427d
public loc_564290
public loc_5642bf
public loc_5642ee
public loc_564318
public loc_564346
.text segment byte public use32 'CODE'
_ZN6CWorld8ShutDownEv:
push ecx
push ebx
push ebp
push esi
push edi
call near ptr _ZN9CIplStore8ShutdownEv
mov ebp, offset _ZN6CWorld15ms_aLodPtrListsE
nop
loc_564060:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_564099
loc_564067:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_564087
cmp al, 5
jae short loc_564087
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_564087:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_564093
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_564093:
test ebx, ebx
mov edi, ebx
jne short loc_564067
loc_564099:
add ebp, 4
cmp ebp, offset _ZN6CWorld23ms_listMovingEntityPtrsE
jl short loc_564060
mov ebp, offset _ZN6CWorld17ms_aRepeatSectorsE
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5640b0:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_5640e9
loc_5640b7:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5640d7
cmp al, 5
jae short loc_5640d7
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5640d7:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5640e3
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5640e3:
test ebx, ebx
mov edi, ebx
jne short loc_5640b7
loc_5640e9:
mov edi, dword ptr [ebp + 4]
test edi, edi
je short loc_564122
loc_5640f0:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_564110
cmp al, 5
jae short loc_564110
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_564110:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_56411c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_56411c:
test ebx, ebx
mov edi, ebx
jne short loc_5640f0
loc_564122:
mov edi, dword ptr [ebp + 8]
test edi, edi
je short loc_564162
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_564130:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_564150
cmp al, 5
jae short loc_564150
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_564150:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_56415c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_56415c:
test ebx, ebx
mov edi, ebx
jne short loc_564130
loc_564162:
add ebp, 0Ch
cmp ebp, offset _ZN6CWorld15ms_aLodPtrListsE
jl near ptr loc_5640b0
mov esi, offset _ZN6CWorld11ms_aSectorsE
mov dword ptr [esp + 010h], esi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_564180:
mov edi, dword ptr [esi]
test edi, edi
je short loc_5641bc
loc_564186:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5641a6
cmp al, 5
jae short loc_5641a6
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5641a6:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5641b2
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5641b2:
test ebx, ebx
mov edi, ebx
jne short loc_564186
mov esi, dword ptr [esp + 010h]
loc_5641bc:
mov edi, dword ptr [esi + 4]
test edi, edi
lea ebp, [esi + 4]
je short loc_5641fc
loc_5641c6:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5641e6
cmp al, 5
jae short loc_5641e6
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5641e6:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5641f2
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5641f2:
test ebx, ebx
mov edi, ebx
jne short loc_5641c6
mov esi, dword ptr [esp + 010h]
loc_5641fc:
mov ecx, esi
call near ptr _ZN18CPtrListSingleLink5FlushEv
mov ecx, ebp
call near ptr _ZN18CPtrListDoubleLink5FlushEv
add esi, 8
cmp esi, offset _ZN6CWorld17ms_aRepeatSectorsE
mov dword ptr [esp + 010h], esi
jl near ptr loc_564180
xor edi, edi
mov esi, offset _ZN6CWorld11ms_aSectorsE
loc_564224:
cmp dword ptr [esi], 0
je short loc_56424e
mov eax, edi
cdq
mov ecx, 078h
idiv ecx
push eax
push edx
push offset aBuildingOverla
push offset gString
call near ptr sprintf
add esp, 010h
mov ecx, esi
call near ptr _ZN18CPtrListSingleLink5FlushEv
loc_56424e:
mov eax, dword ptr [esi + 4]
test eax, eax
lea ebx, [esi + 4]
je short loc_56427d
mov eax, edi
cdq
mov ecx, 078h
idiv ecx
push eax
push edx
push offset aDummyOverlapLi
push offset gString
call near ptr sprintf
add esp, 010h
mov ecx, ebx
call near ptr _ZN18CPtrListDoubleLink5FlushEv
loc_56427d:
add esi, 8
inc edi
cmp esi, offset _ZN6CWorld17ms_aRepeatSectorsE
jl short loc_564224
xor esi, esi
mov edi, offset unk_b992c0
loc_564290:
mov eax, dword ptr [edi - 8]
test eax, eax
lea ebx, [edi - 8]
je short loc_5642bf
mov eax, esi
cdq
mov ecx, 078h
idiv ecx
push eax
push edx
push offset aVehicleOverlap
push offset gString
call near ptr sprintf
add esp, 010h
mov ecx, ebx
call near ptr _ZN18CPtrListDoubleLink5FlushEv
loc_5642bf:
mov eax, dword ptr [edi - 4]
test eax, eax
lea ebx, [edi - 4]
je short loc_5642ee
mov eax, esi
cdq
mov ecx, 078h
idiv ecx
push eax
push edx
push offset aPedOverlapList
push offset gString
call near ptr sprintf
add esp, 010h
mov ecx, ebx
call near ptr _ZN18CPtrListDoubleLink5FlushEv
loc_5642ee:
cmp dword ptr [edi], 0
je short loc_564318
mov eax, esi
cdq
mov ecx, 078h
idiv ecx
push eax
push edx
push offset aObjectOverlapL
push offset gString
call near ptr sprintf
add esp, 010h
mov ecx, edi
call near ptr _ZN18CPtrListDoubleLink5FlushEv
loc_564318:
add edi, 0Ch
inc esi
cmp edi, offset unk_b99ec0
jl near ptr loc_564290
mov ecx, offset _ZN6CWorld23ms_listMovingEntityPtrsE
call near ptr _ZN18CPtrListDoubleLink5FlushEv
mov ecx, offset _ZN6CWorld29ms_listObjectsWithControlCodeE
call near ptr _ZN18CPtrListDoubleLink5FlushEv
mov esi, offset unk_b7cd9c
mov edi, 2
loc_564346:
mov ecx, esi
call near ptr _ZN14CPlayerPedData14DeAllocateDataEv
add esi, 0190h
dec edi
jne short loc_564346
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h
.text ends
end
