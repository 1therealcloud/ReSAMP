.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAEDoorAudioEntity13AddAudioEventEiR7CVectorff:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_:near
extern fZero:byte
extern unk_8599b0:byte
extern unk_8599b4:byte
public _ZN7CGarage15SlideDoorClosedEv
public loc_44a76c
public loc_44a778
public loc_44a77e
public loc_44a7c6
public loc_44a7c9
public loc_44a7dd
public loc_44a7e5
public loc_44a80a
public loc_44a80d
public loc_44a821
.text segment byte public use32 'CODE'
_ZN7CGarage15SlideDoorClosedEv:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
sub esp, 8
push esi
mov esi, ecx
mov al, byte ptr [esi + 04Ch]
cmp al, 02Ch
push edi
jne short loc_44a76c
fmul dword ptr ds:[unk_8599b4]
jmp short loc_44a77e
loc_44a76c:
cmp al, 02Dh
jne short loc_44a778
fmul dword ptr ds:[unk_8599b4]
jmp short loc_44a77e
loc_44a778:
fmul dword ptr ds:[unk_8599b0]
loc_44a77e:
fsubr dword ptr [esi + 038h]
xor edi, edi
mov dword ptr [esp + 0Ch], edi
mov dword ptr [esp + 8], edi
fstp dword ptr [esi + 038h]
fld dword ptr [esi + 038h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jp short loc_44a7e5
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 0Ch]
push ecx
mov ecx, esi
mov dword ptr [esi + 038h], edi
call near ptr _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_
mov ecx, dword ptr [esp + 8]
cmp ecx, edi
je short loc_44a7dd
mov eax, dword ptr [ecx + 014h]
cmp eax, edi
je short loc_44a7c6
add eax, 030h
jmp short loc_44a7c9
loc_44a7c6:
lea eax, [ecx + 4]
loc_44a7c9:
push 03F800000h
push edi
push eax
push 0A2h
lea ecx, [esi + 050h]
call near ptr _ZN18CAEDoorAudioEntity13AddAudioEventEiR7CVectorff
loc_44a7dd:
pop edi
mov al, 1
pop esi
add esp, 8
ret
loc_44a7e5:
lea edx, [esp + 0Ch]
push edx
lea eax, [esp + 0Ch]
push eax
mov ecx, esi
call near ptr _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_
mov ecx, dword ptr [esp + 8]
cmp ecx, edi
je short loc_44a821
mov eax, dword ptr [ecx + 014h]
cmp eax, edi
je short loc_44a80a
add eax, 030h
jmp short loc_44a80d
loc_44a80a:
lea eax, [ecx + 4]
loc_44a80d:
push 03F800000h
push edi
push eax
push 0A1h
lea ecx, [esi + 050h]
call near ptr _ZN18CAEDoorAudioEntity13AddAudioEventEiR7CVectorff
loc_44a821:
pop edi
xor al, al
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
