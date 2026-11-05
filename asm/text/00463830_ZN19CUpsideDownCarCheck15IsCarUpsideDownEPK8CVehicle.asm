.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern fZero:byte
extern unk_858c24:byte
public _ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle
public loc_463849
public loc_463855
public loc_46386e
public loc_46387e
public loc_463892
.text segment byte public use32 'CODE'
_ZN19CUpsideDownCarCheck15IsCarUpsideDownEPK8CVehicle:
mov ecx, dword ptr [esp + 4]
mov eax, dword ptr [ecx + 0590h]
xor edx, edx
test eax, eax
jne short loc_463849
movzx edx, byte ptr [ecx + 0960h]
jmp short loc_463855
loc_463849:
cmp eax, 9
jne short loc_463855
movzx edx, byte ptr [ecx + 0804h]
loc_463855:
push esi
mov esi, dword ptr [ecx + 014h]
fld dword ptr [esi + 028h]
fcomp dword ptr ds:[unk_858c24]
fnstsw ax
test ah, 5
jp short loc_46386e
cmp edx, 4
jb short loc_46387e
loc_46386e:
fld dword ptr [esi + 028h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_463892
loc_46387e:
mov eax, dword ptr [ecx]
push 0
call dword ptr [eax + 0E4h]
test al, al
je short loc_463892
mov al, 1
pop esi
ret 4
loc_463892:
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
