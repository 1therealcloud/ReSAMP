.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel15AddWaveToResultEffPfffP7CVector:near
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern unk_858b3c:byte
public _ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector
public loc_6eb6e1
public loc_6eb6ea
.text segment byte public use32 'CODE'
_ZN11CWaterLevel13GetWaterLevelEfffPfbP7CVector:
mov edx, dword ptr [esp + 0Ch]
sub esp, 8
push ebx
mov ebx, dword ptr [esp + 010h]
push esi
mov esi, dword ptr [esp + 020h]
push edi
mov edi, dword ptr [esp + 01Ch]
lea eax, [esp + 0Ch]
push eax
lea ecx, [esp + 014h]
push ecx
push esi
push edx
push edi
push ebx
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je short loc_6eb6e1
mov al, byte ptr [esp + 028h]
test al, al
jne short loc_6eb6ea
fld dword ptr [esi]
fsub dword ptr [esp + 020h]
fcomp dword ptr ds:[unk_858b3c]
fnstsw ax
test ah, 041h
jne short loc_6eb6ea
mov dword ptr [esi], 0
loc_6eb6e1:
pop edi
pop esi
xor al, al
pop ebx
add esp, 8
ret
loc_6eb6ea:
mov eax, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
push eax
push ecx
push edx
push esi
push edi
push ebx
call near ptr _ZN11CWaterLevel15AddWaveToResultEffPfffP7CVector
add esp, 018h
pop edi
pop esi
mov al, 1
pop ebx
add esp, 8
ret
db 090h,090h,090h
.text ends
end
