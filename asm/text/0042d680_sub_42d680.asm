.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CWorld19ms_nCurrentScanCodeE:byte
extern _ZNK7CEntity14GetBoundCentreEv:near
extern fZero:byte
extern sub_426350:near
extern unk_859000:byte
public sub_42d680
public loc_42d6a0
public loc_42d732
public loc_42d73f
public loc_42d75b
public loc_42d75e
public loc_42d768
public loc_42d772
public loc_42d77b
public loc_42d77e
public loc_42d788
public loc_42d78e
public loc_42d7b1
public loc_42d7c5
public loc_42d7d0
.text segment byte public use32 'CODE'
sub_42d680:
mov eax, dword ptr [esp + 4]
sub esp, 0Ch
push ebx
mov ebx, dword ptr [eax]
test ebx, ebx
je near ptr loc_42d7d0
push ebp
mov ebp, dword ptr [esp + 01Ch]
push esi
push edi
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_42d6a0:
mov esi, dword ptr [ebx]
mov ax, word ptr ds:[_ZN6CWorld19ms_nCurrentScanCodeE]
cmp word ptr [esi + 02Ch], ax
mov ebx, dword ptr [ebx + 4]
je near ptr loc_42d7c5
test byte ptr [esi + 01Ch], 1
je near ptr loc_42d7c5
cmp esi, dword ptr [esp + 028h]
je near ptr loc_42d7c5
lea ecx, [esp + 010h]
push ecx
mov ecx, esi
mov word ptr [esi + 02Ch], ax
call near ptr _ZNK7CEntity14GetBoundCentreEv
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 02Ch]
fnstsw ax
test ah, 041h
jne near ptr loc_42d7c5
fld dword ptr [esp + 010h]
fcomp dword ptr [esp + 034h]
fnstsw ax
test ah, 5
jp near ptr loc_42d7c5
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 030h]
fnstsw ax
test ah, 041h
jne near ptr loc_42d7c5
fld dword ptr [esp + 014h]
fcomp dword ptr [esp + 038h]
fnstsw ax
test ah, 5
jp near ptr loc_42d7c5
mov ecx, dword ptr [esi + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_42d732
lea edi, [esi + 4]
loc_42d732:
mov edx, dword ptr [ebp + 014h]
test edx, edx
lea eax, [edx + 030h]
jne short loc_42d73f
lea eax, [ebp + 4]
loc_42d73f:
fld dword ptr [edi + 8]
fsub dword ptr [eax + 8]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_42d772
test ecx, ecx
je short loc_42d75b
add ecx, 030h
jmp short loc_42d75e
loc_42d75b:
lea ecx, [esi + 4]
loc_42d75e:
test edx, edx
lea eax, [edx + 030h]
jne short loc_42d768
lea eax, [ebp + 4]
loc_42d768:
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
fchs
jmp short loc_42d78e
loc_42d772:
test ecx, ecx
je short loc_42d77b
add ecx, 030h
jmp short loc_42d77e
loc_42d77b:
lea ecx, [esi + 4]
loc_42d77e:
test edx, edx
lea eax, [edx + 030h]
jne short loc_42d788
lea eax, [ebp + 4]
loc_42d788:
fld dword ptr [ecx + 8]
fsub dword ptr [eax + 8]
loc_42d78e:
fcomp dword ptr ds:[unk_859000]
fnstsw ax
test ah, 5
jp short loc_42d7c5
cmp esi, ebp
je short loc_42d7c5
test byte ptr [ebp + 042Bh], 8
je short loc_42d7b1
test byte ptr [esi + 042Bh], 8
jne short loc_42d7c5
loc_42d7b1:
mov edx, dword ptr [esp + 040h]
mov eax, dword ptr [esp + 03Ch]
push edx
push eax
push ebp
push esi
call near ptr sub_426350
add esp, 010h
loc_42d7c5:
test ebx, ebx
jne near ptr loc_42d6a0
pop edi
pop esi
pop ebp
loc_42d7d0:
pop ebx
add esp, 0Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
