.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z23FindPlayerCentreOfWorldi:near
extern _ZN11CPopulation10ms_nNumCopE:byte
extern _ZN11CPopulation11ms_nNumGangE:byte
extern _ZN11CPopulation13ms_nTotalPedsE:byte
extern _ZN11CPopulation14ms_nNumCivMaleE:byte
extern _ZN11CPopulation15AddToPopulationEffff:near
extern _ZN11CPopulation16ms_nNumCivFemaleE:byte
extern _ZN11CPopulation16ms_nNumEmergencyE:byte
extern _ZN11CPopulation16ms_nTotalCivPedsE:byte
extern _ZN11CPopulation17ms_nTotalGangPedsE:byte
extern _ZN11CPopulation24GeneratePedsAtAttractorsE7CVectorffffii:near
extern _ZN11CPopulation25PedCreationDistMultiplierEv:near
extern _ZN11CPopulation25ms_nTotalCarPassengerPedsE:byte
extern _ZN6CWorld13PlayerInFocusE:byte
extern unk_86d284:byte
extern unk_c0ec40:byte
extern unk_c0ec44:byte
extern unk_c0ec48:byte
extern unk_c0ec4c:byte
extern unk_c0ec50:byte
extern unk_c0ec54:byte
extern unk_c0ec58:byte
extern unk_c0ec5c:byte
extern unk_c0ec60:byte
public _ZN11CPopulation25GeneratePedsAtStartOfGameEv
public loc_615ca0
.text segment byte public use32 'CODE'
_ZN11CPopulation25GeneratePedsAtStartOfGameEv:
push esi
push edi
mov esi, 064h
jmp short loc_615ca0
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_615ca0:
mov eax, dword ptr ds:[_ZN11CPopulation14ms_nNumCivMaleE]
mov ecx, dword ptr ds:[_ZN11CPopulation16ms_nNumCivFemaleE]
mov edx, dword ptr ds:[unk_c0ec40]
mov edi, dword ptr ds:[unk_c0ec44]
add ecx, eax
mov eax, dword ptr ds:[_ZN11CPopulation11ms_nNumGangE]
add eax, edx
mov edx, dword ptr ds:[unk_c0ec48]
add eax, edi
mov edi, dword ptr ds:[unk_c0ec4c]
add eax, edx
mov edx, dword ptr ds:[unk_c0ec50]
add eax, edi
mov edi, dword ptr ds:[unk_c0ec54]
add eax, edx
mov edx, dword ptr ds:[unk_c0ec58]
add eax, edi
mov edi, dword ptr ds:[unk_c0ec5c]
add eax, edx
mov edx, dword ptr ds:[unk_c0ec60]
add eax, edi
mov edi, dword ptr ds:[_ZN11CPopulation25ms_nTotalCarPassengerPedsE]
add eax, edx
mov edx, dword ptr ds:[_ZN11CPopulation16ms_nNumEmergencyE]
sub edx, edi
add edx, dword ptr ds:[_ZN11CPopulation10ms_nNumCopE]
add edx, eax
add edx, ecx
mov dword ptr ds:[_ZN11CPopulation16ms_nTotalCivPedsE], ecx
mov dword ptr ds:[_ZN11CPopulation17ms_nTotalGangPedsE], eax
mov dword ptr ds:[_ZN11CPopulation13ms_nTotalPedsE], edx
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_86d284]
push ecx
fstp dword ptr [esp]
push 041200000h
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_86d284]
push ecx
fstp dword ptr [esp]
push 041200000h
call near ptr _ZN11CPopulation15AddToPopulationEffff
add esp, 010h
dec esi
jne near ptr loc_615ca0
movzx eax, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
push eax
call near ptr _Z23FindPlayerCentreOfWorldi
add esp, 4
push 1
push -1
mov esi, eax
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_86d284]
push ecx
fstp dword ptr [esp]
push 041200000h
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_86d284]
mov edx, dword ptr [esi]
mov eax, dword ptr [esi + 4]
push ecx
fstp dword ptr [esp]
push 041200000h
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esi + 8]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
call near ptr _ZN11CPopulation24GeneratePedsAtAttractorsE7CVectorffffii
add esp, 024h
pop edi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
