.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation10ms_nNumCopE:byte
extern _ZN11CPopulation14ms_nNumCivMaleE:byte
extern _ZN11CPopulation14ms_nNumDealersE:byte
extern _ZN11CPopulation16ms_nNumCivFemaleE:byte
extern _ZN11CPopulation16ms_nNumEmergencyE:byte
extern unk_c0ec20:byte
public _ZN11CPopulation14UpdatePedCountEP4CPedh
public loc_6115b3
public loc_6115ba
public loc_6115c1
public loc_6115c8
public loc_6115d0
public loc_6115d7
public loc_6115de
public loc_611607
public loc_61160e
public loc_611615
public loc_61161d
public loc_611624
public loc_61162b
public loc_611631
public loc_611634
public loc_611650
public loc_611664
public loc_611680
.text segment byte public use32 'CODE'
_ZN11CPopulation14UpdatePedCountEP4CPedh:
mov al, byte ptr [esp + 8]
mov ecx, dword ptr [esp + 4]
test al, al
mov eax, dword ptr [ecx + 0474h]
db 075h,05Ch ; jne 0x6115de
test al, 4
db 0Fh,085h,0A7h,00h,00h,00h ; jne 0x611631
or eax, 4
mov dword ptr [ecx + 0474h], eax
mov ecx, dword ptr [ecx + 0598h]
lea eax, [ecx - 4]
cmp eax, 012h
db 0Fh,087h,08Ch,00h,00h,00h ; ja 0x611631
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x611650]
dd offset loc_611650
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x611634]
dd offset loc_611634
loc_6115b3:
inc dword ptr ds:[_ZN11CPopulation14ms_nNumCivMaleE]
ret
loc_6115ba:
inc dword ptr ds:[_ZN11CPopulation10ms_nNumCopE]
ret
loc_6115c1:
inc dword ptr ds:[_ZN11CPopulation16ms_nNumEmergencyE]
ret
loc_6115c8:
inc dword ptr [ecx*4 + unk_c0ec20]
ret
loc_6115d0:
inc dword ptr ds:[_ZN11CPopulation14ms_nNumDealersE]
ret
loc_6115d7:
inc dword ptr ds:[_ZN11CPopulation16ms_nNumCivFemaleE]
ret
loc_6115de:
test al, 4
db 074h,04Fh ; je 0x611631
and eax, 0FFFFFFFBh
mov dword ptr [ecx + 0474h], eax
mov ecx, dword ptr [ecx + 0598h]
lea eax, [ecx - 4]
cmp eax, 012h
db 077h,038h ; ja 0x611631
db 0Fh,0B6h,090h ; movzx edx, byte ptr [eax + 0x611680]
dd offset loc_611680
db 0FFh,024h,095h ; jmp dword ptr [edx*4 + 0x611664]
dd offset loc_611664
loc_611607:
dec dword ptr ds:[_ZN11CPopulation10ms_nNumCopE]
ret
loc_61160e:
dec dword ptr ds:[_ZN11CPopulation16ms_nNumEmergencyE]
ret
loc_611615:
dec dword ptr [ecx*4 + unk_c0ec20]
ret
loc_61161d:
dec dword ptr ds:[_ZN11CPopulation14ms_nNumDealersE]
ret
loc_611624:
dec dword ptr ds:[_ZN11CPopulation14ms_nNumCivMaleE]
ret
loc_61162b:
dec dword ptr ds:[_ZN11CPopulation16ms_nNumCivFemaleE]
loc_611631:
ret
mov edi, edi
loc_611634:
dd offset loc_6115b3
dd offset loc_6115d7
dd offset loc_6115ba
dd offset loc_6115c8
dd offset loc_6115d0
dd offset loc_6115c1
dd offset loc_611631
loc_611650:
db 00h,01h,02h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,04h,05h,05h
db 00h,06h,01h,090h
loc_611664:
dd offset loc_611624
dd offset loc_61162b
dd offset loc_611607
dd offset loc_611615
dd offset loc_61161d
dd offset loc_61160e
dd offset loc_611631
loc_611680:
db 00h,01h,02h,03h,03h,03h,03h,03h,03h,03h,03h,03h,03h,04h,05h,05h
db 00h,06h,01h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
