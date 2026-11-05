.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_4042d0:near
extern unk_8e3ef8:byte
public sub_4045f0
public loc_40461a
public loc_40464d
public loc_404653
.text segment byte public use32 'CODE'
sub_4045f0:
push esi
mov esi, dword ptr [esp + 0Ch]
mov al, byte ptr [esi + 02Ch]
test al, al
je short loc_40461a
mov eax, dword ptr ds:[unk_8e3ef8]
test eax, eax
je short loc_404653
mov eax, dword ptr [esp + 8]
push 0C30C0000h
push eax
mov ecx, esi
call near ptr sub_4042d0
test al, al
jmp short loc_40464d
loc_40461a:
mov ecx, dword ptr [esp + 8]
fld dword ptr [ecx]
fcomp dword ptr [esi]
fnstsw ax
test ah, 5
jnp short loc_404653
fld dword ptr [ecx]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 041h
je short loc_404653
fld dword ptr [ecx + 4]
fcomp dword ptr [esi + 0Ch]
fnstsw ax
test ah, 5
jnp short loc_404653
fld dword ptr [ecx + 4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
loc_40464d:
je short loc_404653
mov byte ptr [esi + 02Eh], 1
loc_404653:
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
