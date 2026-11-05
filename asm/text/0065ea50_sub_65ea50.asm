.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern sub_5facd0:near
extern unk_858b90:byte
public sub_65ea50
public loc_65ea8e
.text segment byte public use32 'CODE'
sub_65ea50:
push ecx
mov ecx, dword ptr [esp + 0Ch]
push esi
push edi
mov edi, dword ptr [esp + 010h]
lea eax, [esp + 8]
push eax
push edi
call near ptr sub_5facd0
mov esi, eax
test esi, esi
je short loc_65ea8e
fld dword ptr [esp + 8]
fcomp dword ptr ds:[unk_858b90]
fnstsw ax
test ah, 5
jp short loc_65ea8e
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_65ea8e
pop edi
mov eax, esi
pop esi
pop ecx
ret
loc_65ea8e:
pop edi
xor eax, eax
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
