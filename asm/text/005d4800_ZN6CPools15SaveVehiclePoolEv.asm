.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi:near
extern _ZN6CPools13GetVehicleRefEP8CVehicle:near
extern _ZN6CPools15ms_pVehiclePoolE:byte
public _ZN6CPools15SaveVehiclePoolEv
public loc_5d4820
public loc_5d4843
public loc_5d484e
public loc_5d4857
public loc_5d4869
public loc_5d4878
public loc_5d48a0
public loc_5d48c3
public loc_5d48ce
public loc_5d48d7
public loc_5d4922
public loc_5d4935
.text segment byte public use32 'CODE'
_ZN6CPools15SaveVehiclePoolEv:
sub esp, 010h
push ebx
push ebp
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
xor ebx, ebx
push esi
mov dword ptr [esp + 0Ch], ebx
mov esi, dword ptr [ebp + 8]
push edi
xor edi, edi
cmp esi, ebx
mov dword ptr [esp + 014h], esi
jbe short loc_5d4878
loc_5d4820:
mov eax, dword ptr [ebp + 4]
cmp byte ptr [edi + eax*1], 0
js short loc_5d4869
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_5d4869
cmp byte ptr [esi + 04A4h], 2
jne short loc_5d4869
xor dl, dl
xor eax, eax
lea ecx, [esi + 0464h]
loc_5d4843:
test dl, dl
jne short loc_5d4857
cmp dword ptr [ecx], 0
je short loc_5d484e
mov dl, 1
loc_5d484e:
inc eax
add ecx, 4
cmp eax, 8
jl short loc_5d4843
loc_5d4857:
mov eax, dword ptr [esi + 0460h]
test eax, eax
jne short loc_5d4869
test dl, dl
jne short loc_5d4869
inc dword ptr [esp + 010h]
loc_5d4869:
mov esi, dword ptr [esp + 014h]
inc edi
add ebx, 0A18h
cmp edi, esi
jb short loc_5d4820
loc_5d4878:
lea ecx, [esp + 010h]
push 4
push ecx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
add esp, 8
xor edi, edi
test esi, esi
jbe near ptr loc_5d4935
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
xor ebx, ebx
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5d48a0:
mov edx, dword ptr [ebp + 4]
cmp byte ptr [edi + edx*1], 0
js short loc_5d4922
mov esi, dword ptr [ebp]
add esi, ebx
je short loc_5d4922
cmp byte ptr [esi + 04A4h], 2
jne short loc_5d4922
xor dl, dl
xor eax, eax
lea ecx, [esi + 0464h]
loc_5d48c3:
test dl, dl
jne short loc_5d48d7
cmp dword ptr [ecx], 0
je short loc_5d48ce
mov dl, 1
loc_5d48ce:
inc eax
add ecx, 4
cmp eax, 8
jl short loc_5d48c3
loc_5d48d7:
mov eax, dword ptr [esi + 0460h]
test eax, eax
jne short loc_5d4922
test dl, dl
jne short loc_5d4922
push esi
call near ptr _ZN6CPools13GetVehicleRefEP8CVehicle
mov dword ptr [esp + 01Ch], eax
movsx eax, word ptr [esi + 022h]
lea ecx, [esp + 01Ch]
push 4
push ecx
mov dword ptr [esp + 028h], eax
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
lea edx, [esp + 028h]
push 4
push edx
call near ptr _ZN19CGenericGameStorage20SaveDataToWorkBufferEPvi
mov eax, dword ptr [esi]
add esp, 014h
mov ecx, esi
call dword ptr [eax + 0100h]
mov ebp, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
loc_5d4922:
mov eax, dword ptr [esp + 014h]
inc edi
add ebx, 0A18h
cmp edi, eax
jb near ptr loc_5d48a0
loc_5d4935:
pop edi
pop esi
pop ebp
mov al, 1
pop ebx
add esp, 010h
ret
db 090h
.text ends
end
