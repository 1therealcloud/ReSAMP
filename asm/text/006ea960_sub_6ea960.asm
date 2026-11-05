.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern sub_6ea8a0:near
extern unk_859014:byte
public sub_6ea960
public loc_6ea9a7
public loc_6ea9ab
public loc_6ea9bb
public loc_6ea9c9
public loc_6ea9d8
public loc_6ea9df
.text segment byte public use32 'CODE'
sub_6ea960:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [esi + 8]
mov edx, dword ptr [esi + 4]
push 0
push 0
lea eax, [esp + 014h]
push eax
mov eax, dword ptr [esi]
push ecx
push edx
push eax
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je short loc_6ea9df
push 041F00000h
push 0
lea ecx, [esp + 0Ch]
push ecx
push esi
call near ptr sub_6ea8a0
add esp, 010h
test al, al
jne short loc_6ea9a7
fld dword ptr ds:[unk_859014]
jmp short loc_6ea9ab
loc_6ea9a7:
fld dword ptr [esp + 4]
loc_6ea9ab:
mov eax, dword ptr [esp + 010h]
test eax, eax
je short loc_6ea9bb
fld dword ptr [esp + 0Ch]
fsub st(0), st(1)
fstp dword ptr [eax]
loc_6ea9bb:
mov eax, dword ptr [esp + 014h]
test eax, eax
je short loc_6ea9c9
mov edx, dword ptr [esp + 0Ch]
mov dword ptr [eax], edx
loc_6ea9c9:
mov eax, dword ptr [esp + 018h]
test eax, eax
je short loc_6ea9d8
fstp dword ptr [eax]
mov al, 1
pop esi
pop ecx
ret
loc_6ea9d8:
fstp st(0)
mov al, 1
pop esi
pop ecx
ret
loc_6ea9df:
xor al, al
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
