.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern fZero:byte
extern unk_8d3640:byte
extern unk_8d3644:byte
extern unk_8d3648:byte
extern unk_8d364c:byte
extern unk_8d3650:byte
extern unk_8d3654:byte
extern unk_8d3658:byte
extern unk_8d365c:byte
extern unk_8d3660:byte
extern unk_8d3664:byte
extern unk_8d3668:byte
extern unk_8d366c:byte
extern unk_c1cc38:byte
extern unk_c1cc3c:byte
extern unk_c1cc40:byte
extern unk_c1cc44:byte
extern unk_c1cc48:byte
extern unk_c1cc4c:byte
extern unk_c1cc50:byte
extern unk_c1cc54:byte
extern unk_c1cc58:byte
public _ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType
public loc_6d476a
public loc_6d4781
public loc_6d4798
public loc_6d47af
public loc_6d47cc
public loc_6d47e5
public loc_6d47f9
public loc_6d480d
public loc_6d4831
public loc_6d4848
public loc_6d4864
.text segment byte public use32 'CODE'
_ZN8CVehicle24GetPlaneOrdnancePositionE13eOrdnanceType:
sub esp, 0Ch
push esi
push edi
movsx edi, word ptr [ecx + 022h]
mov eax, dword ptr [edi*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 05Ch]
add eax, 09Ch
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov esi, dword ptr [eax + 8]
mov dword ptr [esp + 8], ecx
mov dword ptr [esp + 0Ch], edx
fld dword ptr [esp + 8]
mov dword ptr [esp + 010h], esi
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
db 0Fh,08Ah,010h,01h,00h,00h ; jp 0x6d4831
fld dword ptr [esp + 0Ch]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
db 0Fh,08Ah,0FBh,00h,00h,00h ; jp 0x6d4831
fld dword ptr [esp + 010h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
db 0Fh,08Ah,0E6h,00h,00h,00h ; jp 0x6d4831
lea eax, [edi - 01A9h]
cmp eax, 097h
db 0Fh,087h,0B1h,00h,00h,00h ; ja 0x6d480d
db 0Fh,0B6h,080h ; movzx eax, byte ptr [eax + 0x6d4864]
dd offset loc_6d4864
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x6d4848]
dd offset loc_6d4848
loc_6d476a:
mov ecx, dword ptr ds:[unk_8d3640]
mov edx, dword ptr ds:[unk_8d3644]
mov esi, dword ptr ds:[unk_8d3648]
jmp near ptr loc_6d4831
loc_6d4781:
mov ecx, dword ptr ds:[unk_c1cc38]
mov edx, dword ptr ds:[unk_c1cc3c]
mov esi, dword ptr ds:[unk_c1cc40]
jmp near ptr loc_6d4831
loc_6d4798:
mov ecx, dword ptr ds:[unk_8d364c]
mov edx, dword ptr ds:[unk_8d3650]
mov esi, dword ptr ds:[unk_8d3654]
jmp near ptr loc_6d4831
loc_6d47af:
mov eax, dword ptr [esp + 01Ch]
cmp eax, 1
jne short loc_6d47cc
mov ecx, dword ptr ds:[unk_8d3658]
mov edx, dword ptr ds:[unk_8d365c]
mov esi, dword ptr ds:[unk_8d3660]
jmp short loc_6d4831
loc_6d47cc:
cmp eax, 2
jne short loc_6d4831
mov ecx, dword ptr ds:[unk_8d3664]
mov edx, dword ptr ds:[unk_8d3668]
mov esi, dword ptr ds:[unk_8d366c]
jmp short loc_6d4831
loc_6d47e5:
mov ecx, dword ptr ds:[unk_c1cc44]
mov edx, dword ptr ds:[unk_c1cc48]
mov esi, dword ptr ds:[unk_c1cc4c]
jmp short loc_6d4831
loc_6d47f9:
mov ecx, dword ptr ds:[unk_c1cc50]
mov edx, dword ptr ds:[unk_c1cc54]
mov esi, dword ptr ds:[unk_c1cc58]
jmp short loc_6d4831
loc_6d480d:
mov dword ptr [esp + 8], 0
mov ecx, dword ptr [esp + 8]
mov dword ptr [esp + 0Ch], 0
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [esp + 010h], 0
mov esi, dword ptr [esp + 010h]
loc_6d4831:
mov eax, dword ptr [esp + 018h]
mov edi, eax
mov dword ptr [edi], ecx
mov dword ptr [edi + 4], edx
mov dword ptr [edi + 8], esi
pop edi
pop esi
add esp, 0Ch
ret 8
nop
loc_6d4848:
dd offset loc_6d476a
dd offset loc_6d4781
dd offset loc_6d47f9
dd offset loc_6d4798
dd offset loc_6d47af
dd offset loc_6d47e5
dd offset loc_6d480d
loc_6d4864:
db 00h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,01h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,02h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,03h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,04h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h,06h
db 06h,06h,06h,06h,06h,06h,06h,05h,090h,090h,090h,090h
.text ends
end
