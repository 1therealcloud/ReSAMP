.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPed__GetWantedLevel:near
extern TheText:byte
extern _Z13FindPlayerPedi:near
extern _Z17IsPedPointerValidP4CPed:near
extern _ZN10CPlayerPed20SetWantedLevelNoDropEi:near
extern _ZN13CLocalisation10GermanGameEv:near
extern _ZN5CText3GetEPKc:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb:near
extern _ZN7CWanted20SetWantedLevelNoDropEi:near
extern _ZN7CWanted25RegisterCrime_ImmediatelyE10eCrimeTypeRK7CVectorjb:near
extern _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi:near
extern _ZN9CMessages13AddBigMessageEPtjt:near
extern aGoodboy:byte
extern fZero:byte
extern sub_531fc0:near
extern sub_5625f0:near
extern unk_b7ce50:byte
public _ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed
public loc_53203a
public loc_53205e
public loc_5320fa
public loc_532102
public loc_53210e
public loc_532111
public loc_532158
public loc_532196
public loc_53219f
public loc_5321c4
public loc_532200
public loc_532209
public loc_532213
public loc_532215
public loc_532226
.text segment byte public use32 'CODE'
_ZN6CCrime11ReportCrimeE10eCrimeTypeP7CEntityP4CPed:
sub esp, 010h
push ebx
mov ebx, dword ptr [esp + 020h]
test ebx, ebx
push esi
push edi
mov byte ptr [esp + 0Ch], 0
je near ptr loc_532226
mov eax, dword ptr [ebx + 0598h]
test eax, eax
je short loc_53203a
cmp eax, 1
jne near ptr loc_532226
loc_53203a:
mov edi, dword ptr [esp + 024h]
test edi, edi
je short loc_53205e
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 3
jne short loc_53205e
mov eax, dword ptr [edi + 0598h]
push eax
call near ptr _ZN8CPedType39PoliceDontCareAboutCrimesAgainstPedTypeEi
add esp, 4
mov byte ptr [esp + 0Ch], al
loc_53205e:
mov esi, dword ptr [esp + 020h]
cmp esi, 2
jne near ptr loc_5320fa
mov cl, byte ptr [edi + 036h]
and cl, 7
cmp cl, 3
jne near ptr loc_532102
push edi
call near ptr _Z17IsPedPointerValidP4CPed
add esp, 4
test al, al
je short loc_532102
mov ecx, ebx
call near ptr CPed__GetWantedLevel
test eax, eax
jne short loc_532102
test dword ptr [edi + 046Ch], 0800000h
je short loc_532102
mov edi, dword ptr [edi + 0530h]
cmp edi, 036h
je near ptr loc_532226
cmp edi, 037h
je near ptr loc_532226
push 0
push 01388h
push offset aGoodboy
mov ecx, offset TheText
call near ptr _ZN5CText3GetEPKc
push eax
call near ptr _ZN9CMessages13AddBigMessageEPtjt
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul eax, eax, 0190h
mov ecx, dword ptr [eax + unk_b7ce50]
lea eax, [eax + unk_b7ce50]
add esp, 0Ch
add ecx, 032h
mov dword ptr [eax], ecx
pop edi
pop esi
pop ebx
add esp, 010h
ret
loc_5320fa:
test esi, esi
je near ptr loc_532226
loc_532102:
mov eax, dword ptr [ebx + 014h]
test eax, eax
je short loc_53210e
add eax, 030h
jmp short loc_532111
loc_53210e:
lea eax, [ebx + 4]
loc_532111:
mov edx, dword ptr [eax]
mov dword ptr [esp + 010h], edx
mov ecx, dword ptr [eax + 4]
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [eax + 8]
push -1
mov dword ptr [esp + 01Ch], edx
call near ptr _Z13FindPlayerPedi
mov eax, dword ptr [eax + 0480h]
mov ecx, dword ptr [eax]
fld dword ptr [ecx + 014h]
add esp, 4
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 1
jne near ptr loc_532200
mov eax, dword ptr [ebx + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_532158
lea ecx, [ebx + 4]
loc_532158:
push esi
call near ptr sub_531fc0
fstp dword ptr [esp]
mov eax, dword ptr [ecx]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], eax
mov eax, dword ptr [ecx + 4]
mov ecx, dword ptr [ecx + 8]
mov dword ptr [edx + 4], eax
mov dword ptr [edx + 8], ecx
call near ptr sub_5625f0
add esp, 010h
test eax, eax
jne short loc_5321c4
cmp esi, 4
je short loc_532196
cmp esi, 5
je short loc_532196
cmp esi, 0Dh
je short loc_532196
cmp esi, 0Eh
jne short loc_53219f
loc_532196:
call near ptr _ZN13CLocalisation10GermanGameEv
test al, al
jne short loc_5321c4
loc_53219f:
push -1
call near ptr _Z13FindPlayerPedi
mov edx, dword ptr [esp + 010h]
add esp, 4
push edx
mov edx, dword ptr [eax + 0480h]
push edi
lea ecx, [esp + 018h]
push ecx
mov ecx, dword ptr [edx]
push esi
call near ptr _ZN7CWanted13RegisterCrimeE10eCrimeTypeRK7CVectorjb
jmp short loc_532200
loc_5321c4:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [esp + 010h]
mov eax, dword ptr [eax + 0480h]
add esp, 4
push ecx
mov ecx, dword ptr [eax]
push edi
lea edx, [esp + 018h]
push edx
push esi
call near ptr _ZN7CWanted25RegisterCrime_ImmediatelyE10eCrimeTypeRK7CVectorjb
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, dword ptr [eax + 0480h]
mov ecx, dword ptr [ecx]
add esp, 4
push 1
call near ptr _ZN7CWanted20SetWantedLevelNoDropEi
loc_532200:
cmp esi, 3
jne short loc_532209
push 1
jmp short loc_532215
loc_532209:
cmp esi, 5
je short loc_532213
cmp esi, 013h
jne short loc_532226
loc_532213:
push 2
loc_532215:
push -1
call near ptr _Z13FindPlayerPedi
mov ecx, eax
add esp, 4
call near ptr _ZN10CPlayerPed20SetWantedLevelNoDropEi
loc_532226:
pop edi
pop esi
pop ebx
add esp, 010h
ret
db 090h,090h,090h
.text ends
end
