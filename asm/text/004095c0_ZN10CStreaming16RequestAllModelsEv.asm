.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN6CPools13ms_pDummyPoolE:byte
extern _ZN6CPools16ms_pBuildingPoolE:byte
public _ZN10CStreaming16RequestAllModelsEv
public loc_4095e0
public loc_409604
public loc_409609
public loc_409615
public loc_40963a
public loc_40963e
.text segment byte public use32 'CODE'
_ZN10CStreaming16RequestAllModelsEv:
push ebp
mov ebp, dword ptr ds:[_ZN6CPools13ms_pDummyPoolE]
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools16ms_pBuildingPoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
je short loc_409609
push ebx
mov ebx, esi
imul ebx, ebx, 038h
db 08Dh,064h,024h,00h ; lea esp, [esp]
loc_4095e0:
mov eax, dword ptr [edi + 4]
mov cl, byte ptr [esi + eax*1 - 1]
dec esi
sub ebx, 038h
test cl, cl
js short loc_409604
mov eax, dword ptr [edi]
add eax, ebx
je short loc_409604
movsx ecx, word ptr [eax + 022h]
push 0
push ecx
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_409604:
test esi, esi
jne short loc_4095e0
pop ebx
loc_409609:
mov esi, dword ptr [ebp + 8]
test esi, esi
je short loc_40963e
mov edi, esi
imul edi, edi, 038h
loc_409615:
mov edx, dword ptr [ebp + 4]
mov al, byte ptr [esi + edx*1 - 1]
dec esi
sub edi, 038h
test al, al
js short loc_40963a
mov eax, dword ptr [ebp]
add eax, edi
je short loc_40963a
movsx eax, word ptr [eax + 022h]
push 0
push eax
call near ptr _ZN10CStreaming12RequestModelEii
add esp, 8
loc_40963a:
test esi, esi
jne short loc_409615
loc_40963e:
pop edi
pop esi
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
