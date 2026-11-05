.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN10CStreaming11RemoveModelEi:near
extern _ZN6CPools16ms_pBuildingPoolE:byte
public _ZN10CStreaming18RemoveBigBuildingsEv
public loc_4093d0
public loc_409418
public loc_40941c
public loc_409423
.text segment byte public use32 'CODE'
_ZN10CStreaming18RemoveBigBuildingsEv:
push ecx
mov ecx, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
push edi
mov edi, dword ptr [ecx + 8]
test edi, edi
mov dword ptr [esp + 4], ecx
je short loc_409423
push ebx
push ebp
mov ebp, edi
push esi
imul ebp, ebp, 038h
jmp short loc_4093d0
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_4093d0:
mov eax, dword ptr [ecx + 4]
mov dl, byte ptr [edi + eax*1 - 1]
dec edi
sub ebp, 038h
test dl, dl
js short loc_40941c
mov esi, dword ptr [ecx]
add esi, ebp
je short loc_40941c
mov eax, dword ptr [esi + 01Ch]
test ah, 1
je short loc_40941c
test ah, 020h
movsx edx, word ptr [esi + 022h]
mov ebx, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
jne short loc_40941c
mov eax, dword ptr [esi]
mov ecx, esi
call dword ptr [eax + 020h]
cmp word ptr [ebx + 8], 0
jne short loc_409418
movsx ecx, word ptr [esi + 022h]
push ecx
call near ptr _ZN10CStreaming11RemoveModelEi
add esp, 4
loc_409418:
mov ecx, dword ptr [esp + 010h]
loc_40941c:
test edi, edi
jne short loc_4093d0
pop esi
pop ebp
pop ebx
loc_409423:
pop edi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
