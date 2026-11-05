.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CAEDoorAudioEntity13AddAudioEventEiR7CVectorff:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_:near
extern fOne:byte
extern unk_8599a8:byte
extern unk_8599ac:byte
public _ZN7CGarage13SlideDoorOpenEv
public loc_44a67b
public loc_44a687
public loc_44a68d
public loc_44a6df
public loc_44a6e2
public loc_44a6f7
public loc_44a6fe
public loc_44a723
public loc_44a726
public loc_44a73b
.text segment byte public use32 'CODE'
_ZN7CGarage13SlideDoorOpenEv:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
sub esp, 8
push esi
mov esi, ecx
mov al, byte ptr [esi + 04Ch]
cmp al, 02Ch
jne short loc_44a67b
fmul dword ptr ds:[unk_8599ac]
jmp short loc_44a68d
loc_44a67b:
cmp al, 02Dh
jne short loc_44a687
fmul dword ptr ds:[unk_8599ac]
jmp short loc_44a68d
loc_44a687:
fmul dword ptr ds:[unk_8599a8]
loc_44a68d:
fadd dword ptr [esi + 038h]
mov dword ptr [esp + 8], 0
mov dword ptr [esp + 4], 0
fstp dword ptr [esi + 038h]
fld dword ptr [esi + 038h]
fcomp dword ptr ds:[fOne]
fnstsw ax
test ah, 1
jne short loc_44a6fe
lea eax, [esp + 8]
push eax
lea ecx, [esp + 8]
push ecx
mov ecx, esi
mov dword ptr [esi + 038h], 03F800000h
call near ptr _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_
mov eax, dword ptr [esp + 4]
test eax, eax
je short loc_44a6f7
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_44a6df
lea eax, [ecx + 030h]
jmp short loc_44a6e2
loc_44a6df:
add eax, 4
loc_44a6e2:
push 03F800000h
push 0
push eax
push 0A0h
lea ecx, [esi + 050h]
call near ptr _ZN18CAEDoorAudioEntity13AddAudioEventEiR7CVectorff
loc_44a6f7:
mov al, 1
pop esi
add esp, 8
ret
loc_44a6fe:
lea edx, [esp + 8]
push edx
lea eax, [esp + 8]
push eax
mov ecx, esi
call near ptr _ZN7CGarage19FindDoorsWithGarageEPP7CObjectS2_
mov ecx, dword ptr [esp + 4]
test ecx, ecx
je short loc_44a73b
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_44a723
add eax, 030h
jmp short loc_44a726
loc_44a723:
lea eax, [ecx + 4]
loc_44a726:
push 03F800000h
push 0
push eax
push 09Fh
lea ecx, [esi + 050h]
call near ptr _ZN18CAEDoorAudioEntity13AddAudioEventEiR7CVectorff
loc_44a73b:
xor al, al
pop esi
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
