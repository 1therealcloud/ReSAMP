.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CPtrListDoubleLink5FlushEv:near
extern _ZN18CPtrListSingleLink5FlushEv:near
extern _ZN6CWorld11ms_aSectorsE:byte
extern _ZN6CWorld17ms_aRepeatSectorsE:byte
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern unk_b992c0:byte
extern unk_b99ec0:byte
public _sub_563840
public loc_563850
public loc_563856
public loc_563876
public loc_563882
public loc_56388c
public loc_563896
public loc_5638b6
public loc_5638c2
public loc_5638cc
public loc_5638f2
public loc_563900
public loc_563920
public loc_56392c
public loc_563932
.text segment byte public use32 'CODE'
_sub_563840:
push ecx
push ebx
push ebp
push esi
mov esi, offset _ZN6CWorld11ms_aSectorsE
push edi
mov dword ptr [esp + 010h], esi
mov edi, edi
loc_563850:
mov edi, dword ptr [esi]
test edi, edi
je short loc_56388c
loc_563856:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_563876
cmp al, 5
jae short loc_563876
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_563876:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_563882
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_563882:
test ebx, ebx
mov edi, ebx
jne short loc_563856
mov esi, dword ptr [esp + 010h]
loc_56388c:
mov edi, dword ptr [esi + 4]
test edi, edi
lea ebp, [esi + 4]
je short loc_5638cc
loc_563896:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5638b6
cmp al, 5
jae short loc_5638b6
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5638b6:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_5638c2
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_5638c2:
test ebx, ebx
mov edi, ebx
jne short loc_563896
mov esi, dword ptr [esp + 010h]
loc_5638cc:
mov ecx, esi
call near ptr _ZN18CPtrListSingleLink5FlushEv
mov ecx, ebp
call near ptr _ZN18CPtrListDoubleLink5FlushEv
add esi, 8
cmp esi, offset _ZN6CWorld17ms_aRepeatSectorsE
mov dword ptr [esp + 010h], esi
jl near ptr loc_563850
mov ebp, offset unk_b992c0
loc_5638f2:
mov edi, dword ptr [ebp]
test edi, edi
je short loc_563932
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_563900:
mov esi, dword ptr [edi]
mov eax, dword ptr [esi]
mov ebx, dword ptr [edi + 4]
mov ecx, esi
call dword ptr [eax + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_563920
cmp al, 5
jae short loc_563920
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_563920:
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_56392c
mov edx, dword ptr [ecx]
push 1
call dword ptr [edx]
loc_56392c:
test ebx, ebx
mov edi, ebx
jne short loc_563900
loc_563932:
add ebp, 0Ch
cmp ebp, offset unk_b99ec0
jl short loc_5638f2
pop edi
pop esi
pop ebp
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
