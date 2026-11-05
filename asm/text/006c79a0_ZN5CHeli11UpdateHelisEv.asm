.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z13FindPlayerPedi:near
extern _Z15FindPlayerCoorsi:near
extern _Z16FindPlayerWantedi:near
extern _ZN10CCullZones12PlayerNoRainEv:near
extern _ZN5CGame8currAreaE:byte
extern _ZN5CHeli12GenerateHeliEP4CPedb:near
extern _ZN5CHeli19bPoliceHelisAllowedE:byte
extern _ZN5CHeli20NumberOfSearchLightsE:byte
extern _ZN5CHeli6pHelisE:byte
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CWanted18NumOfHelisRequiredEv:near
extern _ZN8CWeather14NewWeatherTypeE:byte
extern _ZN8CWeather14OldWeatherTypeE:byte
extern unk_858f98:byte
extern unk_8e72f0:byte
extern unk_8e73a4:byte
extern unk_b7cb8c:byte
extern unk_c1c960:byte
extern unk_c1c968:byte
public _ZN5CHeli11UpdateHelisEv
public loc_6c79f4
public loc_6c7a18
public loc_6c7a2a
public loc_6c7a2c
public loc_6c7a37
public loc_6c7a4e
public loc_6c7a50
public loc_6c7a71
public loc_6c7a87
public loc_6c7a96
public loc_6c7a9f
public loc_6c7aea
public loc_6c7af9
public loc_6c7b0d
public loc_6c7b12
public loc_6c7b20
public loc_6c7b51
public loc_6c7bb0
public loc_6c7bb6
public loc_6c7bbc
public loc_6c7bee
public loc_6c7c0c
public loc_6c7c3f
.text segment byte public use32 'CODE'
_ZN5CHeli11UpdateHelisEv:
sub esp, 010h
push ebx
push ebp
push esi
push -1
xor esi, esi
xor bl, bl
mov dword ptr ds:[_ZN5CHeli20NumberOfSearchLightsE], 0
call near ptr _Z16FindPlayerWantedi
add esp, 4
mov ecx, eax
call near ptr _ZN7CWanted18NumOfHelisRequiredEv
mov ebp, eax
mov eax, dword ptr ds:[_ZN5CHeli6pHelisE]
test eax, eax
mov ecx, 01F1h
je short loc_6c79f4
cmp word ptr [eax + 022h], cx
mov esi, 1
jne short loc_6c79f4
test dword ptr [eax + 040h], 020000000h
jne short loc_6c79f4
test byte ptr [eax + 042Bh], 040h
jne short loc_6c79f4
mov bl, 1
loc_6c79f4:
mov eax, dword ptr ds:[unk_c1c968]
test eax, eax
je short loc_6c7a18
inc esi
cmp word ptr [eax + 022h], cx
jne short loc_6c7a18
test dword ptr [eax + 040h], 020000000h
jne short loc_6c7a18
test byte ptr [eax + 042Bh], 040h
jne short loc_6c7a18
mov bl, 1
loc_6c7a18:
call near ptr _ZN10CCullZones12PlayerNoRainEv
test al, al
jne short loc_6c7a2a
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
test eax, eax
je short loc_6c7a2c
loc_6c7a2a:
xor ebp, ebp
loc_6c7a2c:
mov al, byte ptr ds:[_ZN5CHeli19bPoliceHelisAllowedE]
test al, al
jne short loc_6c7a37
xor ebp, ebp
loc_6c7a37:
mov eax, 013h
cmp word ptr ds:[_ZN8CWeather14OldWeatherTypeE], ax
je short loc_6c7a4e
cmp word ptr ds:[_ZN8CWeather14NewWeatherTypeE], ax
jne short loc_6c7a50
loc_6c7a4e:
xor ebp, ebp
loc_6c7a50:
mov edx, dword ptr ds:[_ZN5CHeli6pHelisE]
test edx, edx
mov al, bl
mov byte ptr [esp + 0Ch], al
mov ecx, 01E8h
je short loc_6c7a71
cmp word ptr [edx + 022h], cx
jne short loc_6c7a71
xor al, al
mov byte ptr [esp + 0Ch], al
loc_6c7a71:
mov edx, dword ptr ds:[unk_c1c968]
test edx, edx
je short loc_6c7a87
cmp word ptr [edx + 022h], cx
jne short loc_6c7a87
xor al, al
mov byte ptr [esp + 0Ch], al
loc_6c7a87:
mov cl, byte ptr ds:[unk_b7cb8c]
test cl, cl
jne short loc_6c7aea
mov byte ptr [esp + 0Ch], 0
loc_6c7a96:
cmp byte ptr ds:[unk_8e73a4], 1
jne short loc_6c7b12
loc_6c7a9f:
mov eax, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp eax, dword ptr ds:[unk_c1c960]
jbe short loc_6c7b12
add eax, 03A98h
cmp esi, ebp
mov dword ptr ds:[unk_c1c960], eax
jge short loc_6c7b12
mov eax, dword ptr [esp + 0Ch]
push eax
push -1
call near ptr _Z13FindPlayerPedi
add esp, 4
push eax
call near ptr _ZN5CHeli12GenerateHeliEP4CPedb
mov ecx, eax
mov eax, dword ptr ds:[_ZN5CHeli6pHelisE]
add esp, 8
test eax, eax
jne short loc_6c7af9
mov dword ptr ds:[_ZN5CHeli6pHelisE], ecx
push offset _ZN5CHeli6pHelisE
jmp short loc_6c7b0d
loc_6c7aea:
test al, al
je short loc_6c7a96
cmp byte ptr ds:[unk_8e72f0], 1
je short loc_6c7a9f
jmp short loc_6c7b12
loc_6c7af9:
mov eax, dword ptr ds:[unk_c1c968]
test eax, eax
jne short loc_6c7b12
mov dword ptr ds:[unk_c1c968], ecx
push offset unk_c1c968
loc_6c7b0d:
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6c7b12:
mov esi, offset _ZN5CHeli6pHelisE
mov bl, 02Ah
push edi
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_6c7b20:
mov eax, dword ptr [esi]
test eax, eax
je near ptr loc_6c7bbc
test dword ptr [eax + 040h], 020000000h
jne short loc_6c7bb0
test byte ptr [eax + 042Bh], 040h
jne short loc_6c7bb0
cmp byte ptr [eax + 03BAh], bl
jne short loc_6c7bbc
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edi, [ecx + 030h]
jne short loc_6c7b51
lea edi, [eax + 4]
loc_6c7b51:
lea ecx, [esp + 014h]
push -1
push ecx
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax]
fsub dword ptr [edi]
add esp, 8
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fabs
fcomp dword ptr ds:[unk_858f98]
fnstsw ax
test ah, 041h
jne short loc_6c7bbc
mov edx, dword ptr [esi]
push edx
call near ptr _ZN6CWorld6RemoveEP7CEntity
mov ecx, dword ptr [esi]
add esp, 4
test ecx, ecx
je short loc_6c7bb6
mov eax, dword ptr [ecx]
push 1
call dword ptr [eax]
jmp short loc_6c7bb6
loc_6c7bb0:
mov byte ptr [eax + 03BAh], bl
loc_6c7bb6:
mov dword ptr [esi], 0
loc_6c7bbc:
add esi, 4
cmp esi, offset _ZN5CHeli20NumberOfSearchLightsE
jl near ptr loc_6c7b20
mov edx, dword ptr ds:[_ZN5CHeli6pHelisE]
test edx, edx
mov eax, ebp
mov ecx, 042C80000h
pop edi
je short loc_6c7c0c
cmp byte ptr [edx + 03BAh], bl
je short loc_6c7c0c
test ebp, ebp
jle short loc_6c7bee
lea eax, [ebp - 1]
jmp short loc_6c7c0c
loc_6c7bee:
mov byte ptr [edx + 03BAh], bl
mov edx, dword ptr ds:[_ZN5CHeli6pHelisE]
mov dword ptr [edx + 09B0h], ecx
mov edx, dword ptr ds:[_ZN5CHeli6pHelisE]
mov dword ptr [edx + 09A8h], ecx
loc_6c7c0c:
mov edx, dword ptr ds:[unk_c1c968]
test edx, edx
je short loc_6c7c3f
cmp byte ptr [edx + 03BAh], bl
je short loc_6c7c3f
test eax, eax
jg short loc_6c7c3f
mov byte ptr [edx + 03BAh], bl
mov eax, dword ptr ds:[unk_c1c968]
mov dword ptr [eax + 09B0h], ecx
mov edx, dword ptr ds:[unk_c1c968]
mov dword ptr [edx + 09A8h], ecx
loc_6c7c3f:
pop esi
pop ebp
pop ebx
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
