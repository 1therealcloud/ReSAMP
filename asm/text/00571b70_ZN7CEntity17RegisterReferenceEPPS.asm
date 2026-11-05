.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CPools11ms_pPedPoolE:byte
extern _ZN6CPools14ms_pObjectPoolE:byte
extern _ZN6CPools15ms_pVehiclePoolE:byte
extern _ZN7CEntity15PruneReferencesEv:near
extern unk_ba1768:byte
public _ZN7CEntity17RegisterReferenceEPPS_
public loc_571b90
public loc_571ba0
public loc_571bb3
public loc_571bd8
public loc_571c02
public loc_571c0e
public loc_571c23
public loc_571c49
public loc_571c51
public loc_571c66
public loc_571c8c
public loc_571c90
public loc_571c97
public loc_571cae
.text segment byte public use32 'CODE'
_ZN7CEntity17RegisterReferenceEPPS_:
push ebp
mov ebp, ecx
mov al, byte ptr [ebp + 036h]
and al, 7
cmp al, 1
jne short loc_571b90
test dword ptr [ebp + 01Ch], 04400000h
jne short loc_571b90
mov al, byte ptr [ebp + 02Eh]
test al, al
je near ptr loc_571cae
loc_571b90:
mov eax, dword ptr [ebp + 024h]
test eax, eax
je short loc_571bb3
jmp short loc_571ba0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_571ba0:
mov ecx, dword ptr [eax + 4]
cmp ecx, dword ptr [esp + 8]
je near ptr loc_571cae
mov eax, dword ptr [eax]
test eax, eax
jne short loc_571ba0
loc_571bb3:
mov eax, dword ptr ds:[unk_ba1768]
test eax, eax
jne near ptr loc_571c97
push ebx
push esi
push edi
mov edi, dword ptr ds:[_ZN6CPools11ms_pPedPoolE]
mov esi, dword ptr [edi + 8]
test esi, esi
je short loc_571c0e
mov ebx, esi
imul ebx, ebx, 07C4h
loc_571bd8:
mov edx, dword ptr [edi + 4]
mov cl, byte ptr [esi + edx*1 - 1]
dec esi
sub ebx, 07C4h
test cl, cl
js short loc_571c02
mov ecx, dword ptr [edi]
add ecx, ebx
je short loc_571c02
call near ptr _ZN7CEntity15PruneReferencesEv
mov eax, dword ptr ds:[unk_ba1768]
test eax, eax
jne near ptr loc_571c90
loc_571c02:
test esi, esi
jne short loc_571bd8
test eax, eax
jne near ptr loc_571c90
loc_571c0e:
mov ebx, dword ptr ds:[_ZN6CPools15ms_pVehiclePoolE]
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_571c51
mov edi, esi
imul edi, edi, 0A18h
loc_571c23:
mov ecx, dword ptr [ebx + 4]
mov dl, byte ptr [esi + ecx*1 - 1]
dec esi
sub edi, 0A18h
test dl, dl
js short loc_571c49
mov ecx, dword ptr [ebx]
add ecx, edi
je short loc_571c49
call near ptr _ZN7CEntity15PruneReferencesEv
mov eax, dword ptr ds:[unk_ba1768]
test eax, eax
jne short loc_571c90
loc_571c49:
test esi, esi
jne short loc_571c23
test eax, eax
jne short loc_571c90
loc_571c51:
mov ebx, dword ptr ds:[_ZN6CPools14ms_pObjectPoolE]
mov esi, dword ptr [ebx + 8]
test esi, esi
je short loc_571c90
mov edi, esi
imul edi, edi, 019Ch
loc_571c66:
mov edx, dword ptr [ebx + 4]
mov cl, byte ptr [esi + edx*1 - 1]
dec esi
sub edi, 019Ch
test cl, cl
js short loc_571c8c
mov ecx, dword ptr [ebx]
add ecx, edi
je short loc_571c8c
call near ptr _ZN7CEntity15PruneReferencesEv
mov eax, dword ptr ds:[unk_ba1768]
test eax, eax
jne short loc_571c90
loc_571c8c:
test esi, esi
jne short loc_571c66
loc_571c90:
test eax, eax
pop edi
pop esi
pop ebx
je short loc_571cae
loc_571c97:
mov ecx, dword ptr [eax]
mov dword ptr ds:[unk_ba1768], ecx
mov edx, dword ptr [ebp + 024h]
mov ecx, dword ptr [esp + 8]
mov dword ptr [eax], edx
mov dword ptr [ebp + 024h], eax
mov dword ptr [eax + 4], ecx
loc_571cae:
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
