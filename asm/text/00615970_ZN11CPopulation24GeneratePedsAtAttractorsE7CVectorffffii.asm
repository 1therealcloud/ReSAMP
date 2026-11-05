.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CCamera__IsSphereVisible:near
extern TheCamera:byte
extern _ZN10CPlaceable14AllocateMatrixEv:near
extern _ZN10CStreaming18GetDefaultCopModelEv:near
extern _ZN11CPopulation16bInPoliceStationE:byte
extern _ZN11CPopulation17AddPedAtAttractorEiP9C2dEffect7CVectorP7CEntityi:near
extern _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc:near
extern _ZN5CGame8currAreaE:byte
extern _ZN6CClock18ms_nGameClockHoursE:byte
extern _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb:near
extern _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix:near
extern _ZmlRK7CMatrixRK7CVector:near
extern canPedModelRunScript:near
extern random:near
extern sub_533410:near
public _ZN11CPopulation24GeneratePedsAtAttractorsE7CVectorffffii
public loc_615998
public loc_6159e0
public loc_615a00
public loc_615a4d
public loc_615a66
public loc_615a8c
public loc_615ac0
public loc_615b53
public loc_615b65
public loc_615bc7
public loc_615be3
public loc_615c36
public loc_615c4f
public loc_615c57
.text segment byte public use32 'CODE'
_ZN11CPopulation24GeneratePedsAtAttractorsE7CVectorffffii:
sub esp, 082Ch
push ebx
push ebp
push esi
mov esi, dword ptr [esp + 085Ch]
push edi
xor edi, edi
cmp esi, edi
mov dword ptr [esp + 010h], edi
jne short loc_615998
xor eax, eax
pop edi
pop esi
pop ebp
pop ebx
add esp, 082Ch
ret
loc_615998:
mov edx, dword ptr [esp + 0850h]
push edi
push 1
push edi
push edi
push 1
lea eax, [esp + 050h]
push eax
push 0200h
lea ecx, [esp + 03Ch]
push ecx
push edi
push edx
lea eax, [esp + 0868h]
push eax
mov dword ptr [esp + 04Ch], 0FFFFFFFFh
call near ptr _ZN6CWorld18FindObjectsInRangeERK7CVectorfbPssPP7CEntitybbbbb
add esp, 02Ch
cmp esi, edi
jle near ptr loc_615c57
mov ebx, dword ptr [esp + 085Ch]
mov edi, edi
loc_6159e0:
cmp edi, 0Ch
jge near ptr loc_615c57
inc edi
xor ebp, ebp
cmp word ptr [esp + 020h], bp
mov dword ptr [esp + 02Ch], edi
jle near ptr loc_615c4f
jmp short loc_615a00
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_615a00:
test esi, esi
je near ptr loc_615c57
mov ecx, dword ptr [esp + ebp*4 + 03Ch]
mov eax, dword ptr [ecx + 018h]
test eax, eax
je near ptr loc_615c36
movzx edx, byte ptr [ecx + 02Fh]
cmp dword ptr ds:[_ZN5CGame8currAreaE], edx
jne near ptr loc_615c36
push 1
push 3
call near ptr sub_533410
mov edi, eax
test edi, edi
je near ptr loc_615c36
mov al, byte ptr [edi + 034h]
test al, al
je short loc_615a4d
cmp al, 1
je short loc_615a4d
cmp al, 2
je short loc_615a4d
cmp al, 8
jne short loc_615a66
loc_615a4d:
movzx eax, byte ptr ds:[_ZN6CClock18ms_nGameClockHoursE]
cmp eax, 8
jle near ptr loc_615c36
cmp eax, 014h
jge near ptr loc_615c36
loc_615a66:
test byte ptr [edi + 037h], 1
je short loc_615a8c
mov eax, dword ptr [esp + ebp*4 + 03Ch]
mov cl, byte ptr [eax + 036h]
and cl, 7
cmp cl, 4
jne near ptr loc_615c36
test byte ptr [eax + 0143h], 1
je near ptr loc_615c36
loc_615a8c:
mov esi, dword ptr [esp + ebp*4 + 03Ch]
mov edx, edi
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
mov dword ptr [esp + 014h], eax
mov dword ptr [esp + 018h], ecx
mov dword ptr [esp + 01Ch], edx
mov eax, dword ptr [esi + 014h]
test eax, eax
jne short loc_615ac0
mov ecx, esi
call near ptr _ZN10CPlaceable14AllocateMatrixEv
mov eax, dword ptr [esi + 014h]
push eax
lea ecx, [esi + 4]
call near ptr _ZNK16CSimpleTransform12UpdateMatrixEP7CMatrix
loc_615ac0:
mov esi, dword ptr [esi + 014h]
lea ecx, [esp + 014h]
push ecx
lea edx, [esp + 034h]
push esi
push edx
call near ptr _ZmlRK7CMatrixRK7CVector
fld dword ptr [esp + 084Ch]
mov ecx, dword ptr [eax]
mov dword ptr [esp + 020h], ecx
fsub dword ptr [esp + 020h]
mov edx, dword ptr [eax + 4]
fld dword ptr [esp + 0850h]
mov dword ptr [esp + 024h], edx
fsub dword ptr [esp + 024h]
mov eax, dword ptr [eax + 8]
fld dword ptr [esp + 0854h]
mov dword ptr [esp + 028h], eax
fsub dword ptr [esp + 028h]
fld st(0)
add esp, 0Ch
fmul st(0), st(1)
push 040000000h
fld st(2)
lea ecx, [esp + 018h]
fmul st(0), st(3)
push ecx
mov ecx, offset TheCamera
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fstp dword ptr [esp + 030h]
call near ptr CCamera__IsSphereVisible
test al, al
je short loc_615b53
mov edx, dword ptr [esp + 0850h]
fld dword ptr [esp + 084Ch]
mov dword ptr [esp + 024h], edx
jmp short loc_615b65
loc_615b53:
mov eax, dword ptr [esp + 0858h]
fld dword ptr [esp + 0854h]
mov dword ptr [esp + 024h], eax
loc_615b65:
fld dword ptr [esp + 028h]
fcomp st(1)
fnstsw ax
fstp st(0)
test ah, 041h
jne near ptr loc_615c36
fld dword ptr [esp + 028h]
fcomp dword ptr [esp + 024h]
fnstsw ax
test ah, 5
jp near ptr loc_615c36
mov al, byte ptr ds:[_ZN11CPopulation16bInPoliceStationE]
test al, al
je short loc_615bc7
push 064h
push 0
call near ptr random
add esp, 8
cmp eax, 046h
jg short loc_615bc7
lea ecx, [edi + 038h]
push ecx
call near ptr _ZN10CStreaming18GetDefaultCopModelEv
push eax
call near ptr canPedModelRunScript
add esp, 8
test al, al
je short loc_615bc7
call near ptr _ZN10CStreaming18GetDefaultCopModelEv
mov ebx, 1
jmp short loc_615be3
loc_615bc7:
lea edx, [edi + 038h]
push edx
push 1
push 1
push 1
push -1
push -1
push -1
push 0
push 0
call near ptr _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc
add esp, 024h
loc_615be3:
test eax, eax
jle short loc_615c36
cmp eax, 7
je short loc_615c36
mov ecx, dword ptr [esp + ebp*4 + 03Ch]
push ebx
push ecx
mov ecx, dword ptr [esp + 01Ch]
sub esp, 0Ch
mov edx, esp
mov dword ptr [edx], ecx
mov ecx, dword ptr [esp + 02Ch]
mov dword ptr [edx + 4], ecx
mov ecx, dword ptr [esp + 030h]
push edi
push eax
mov dword ptr [edx + 8], ecx
call near ptr _ZN11CPopulation17AddPedAtAttractorEiP9C2dEffect7CVectorP7CEntityi
add esp, 01Ch
test al, al
je short loc_615c36
mov ecx, dword ptr [esp + 010h]
inc ecx
cmp ebx, -1
mov dword ptr [esp + 010h], ecx
je short loc_615c57
dec dword ptr [esp + 0860h]
mov dword ptr [esp + 02Ch], 0
loc_615c36:
movsx edx, word ptr [esp + 020h]
mov esi, dword ptr [esp + 0860h]
inc ebp
cmp ebp, edx
jl near ptr loc_615a00
mov edi, dword ptr [esp + 02Ch]
loc_615c4f:
test esi, esi
jg near ptr loc_6159e0
loc_615c57:
mov eax, dword ptr [esp + 010h]
pop edi
pop esi
pop ebp
pop ebx
add esp, 082Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
