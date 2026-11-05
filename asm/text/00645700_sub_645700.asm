.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_509760:near
public sub_645700
public loc_64572f
public loc_645755
.text segment byte public use32 'CODE'
sub_645700:
mov al, byte ptr [esp + 0Ch]
test al, al
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
jne short loc_64572f
lea eax, [esi + 0Ch]
push edi
push eax
call near ptr sub_509760
add esp, 8
test al, al
jne short loc_64572f
fld dword ptr [esi + 018h]
fcomp dword ptr [esp + 010h]
fnstsw ax
test ah, 044h
jnp short loc_645755
loc_64572f:
mov edx, dword ptr [edi]
lea ecx, [esi + 0Ch]
mov dword ptr [ecx], edx
mov eax, dword ptr [edi + 4]
mov dword ptr [ecx + 4], eax
mov edx, dword ptr [edi + 8]
mov eax, dword ptr [esp + 010h]
mov dword ptr [ecx + 8], edx
mov cl, byte ptr [esi + 01Ch]
and cl, 0F0h
or cl, 020h
mov dword ptr [esi + 018h], eax
mov byte ptr [esi + 01Ch], cl
loc_645755:
pop edi
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
