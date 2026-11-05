.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CAESound11SetPositionE7CVector:near
extern fZero:byte
public sub_4eff50
public loc_4eff6d
public loc_4eff70
public loc_4eff8e
public loc_4eff94
public loc_4effc1
.text segment byte public use32 'CODE'
sub_4eff50:
push esi
mov esi, ecx
mov al, byte ptr [esi + 056h]
test al, al
jns short loc_4eff94
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4eff8e
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_4eff6d
lea eax, [ecx + 030h]
jmp short loc_4eff70
loc_4eff6d:
add eax, 4
loc_4eff70:
mov edx, dword ptr [eax]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
mov ecx, esi
call near ptr _ZN8CAESound11SetPositionE7CVector
jmp short loc_4eff94
loc_4eff8e:
mov word ptr [esi + 068h], 1
loc_4eff94:
test byte ptr [esi + 056h], 4
je short loc_4effc1
mov ecx, dword ptr [esi + 4]
test ecx, ecx
je short loc_4effc1
mov eax, dword ptr [esp + 8]
mov edx, dword ptr [ecx]
push eax
push esi
call dword ptr [edx]
fld dword ptr [esi + 020h]
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 044h
jp short loc_4effc1
mov ecx, dword ptr [esi + 01Ch]
mov dword ptr [esi + 064h], ecx
loc_4effc1:
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
