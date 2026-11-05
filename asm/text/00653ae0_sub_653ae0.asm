.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858b3c:byte
extern unk_858c9c:byte
extern unk_86f11c:byte
extern unk_86f124:byte
public sub_653ae0
public loc_653afb
public loc_653b01
public loc_653b0b
public loc_653b12
public loc_653b35
.text segment byte public use32 'CODE'
sub_653ae0:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
mov esi, ecx
mov ecx, edi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je short loc_653afb
fld dword ptr ds:[unk_86f124]
jmp short loc_653b01
loc_653afb:
fld dword ptr ds:[unk_86f11c]
loc_653b01:
fcomp dword ptr [esi + 010h]
fnstsw ax
test ah, 5
jp short loc_653b12
loc_653b0b:
pop edi
mov al, 1
pop esi
ret 4
loc_653b12:
fld dword ptr [edi + 0E8h]
fcomp dword ptr ds:[unk_858c9c]
fnstsw ax
test ah, 5
jp short loc_653b35
fld dword ptr [esi + 010h]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
je short loc_653b0b
loc_653b35:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h
.text ends
end
