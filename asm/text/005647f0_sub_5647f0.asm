.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern sub_546ff0:near
public sub_5647f0
public loc_564810
public loc_56485b
public loc_564863
public loc_56486a
public loc_56486e
public loc_564887
public loc_5648d1
public loc_5648f4
public loc_5648fc
public loc_56491f
public loc_564927
public loc_564957
public loc_56495f
.text segment byte public use32 'CODE'
sub_5647f0:
push ebx
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
push ebp
push esi
push edi
mov edi, dword ptr [ebx + 8]
test edi, edi
je short loc_56486e
mov ebp, edi
imul ebp, ebp, 0A18h
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_564810:
mov eax, dword ptr [ebx + 4]
mov cl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 0A18h
test cl, cl
js short loc_56486a
mov esi, dword ptr [ebx]
add esi, ebp
je short loc_56486a
mov eax, dword ptr [esi + 0FCh]
test eax, eax
je short loc_56486a
mov ecx, esi
mov dword ptr [esi + 0128h], eax
call near ptr sub_546ff0
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_564863
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_56485b
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_564863
loc_56485b:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_564863:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
loc_56486a:
test edi, edi
jne short loc_564810
loc_56486e:
mov ebp, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov edi, dword ptr [ebp + 8]
test edi, edi
je near ptr loc_56495f
mov ebx, edi
imul ebx, ebx, 019Ch
loc_564887:
mov ecx, dword ptr [ebp + 4]
mov al, byte ptr [edi + ecx*1 - 1]
dec edi
sub ebx, 019Ch
test al, al
js near ptr loc_564957
mov esi, dword ptr [ebp]
add esi, ebx
je near ptr loc_564957
mov eax, dword ptr [esi + 0FCh]
test eax, eax
je near ptr loc_564957
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 0Ch]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
jbe short loc_5648d1
cmp al, 5
jae short loc_5648d1
mov ecx, esi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
loc_5648d1:
mov ecx, esi
call near ptr sub_546ff0
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_5648fc
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_5648f4
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_5648fc
loc_5648f4:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_5648fc:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov eax, dword ptr [esi + 018h]
test eax, eax
je short loc_564927
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [esi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_56491f
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_564927
loc_56491f:
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_564927:
mov ecx, esi
call near ptr _ZN7CEntity13UpdateRwFrameEv
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 8]
mov al, byte ptr [esi + 036h]
and al, 7
cmp al, 1
je short loc_564957
cmp al, 5
je short loc_564957
mov eax, dword ptr [esi + 01Ch]
test al, 4
jne short loc_564957
test eax, 040000h
jne short loc_564957
mov ecx, esi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_564957:
test edi, edi
jne near ptr loc_564887
loc_56495f:
pop edi
pop esi
pop ebp
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
