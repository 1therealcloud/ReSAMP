.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPopulation25PedCreationDistMultiplierEv:near
extern _ZN11CPopulation9RemovePedEP4CPed:near
extern _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump:near
extern _ZN4CPed12CanBeDeletedEv:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CDarkel13FrenzyOnGoingEv:near
extern _ZN7CEntity13GetIsOnScreenEv:near
extern _ZN9CGangWars22GangWarFightingGoingOnEv:near
extern _ZNK4CPed8IsPlayerEv:near
extern unk_858ca4:byte
extern unk_858fe8:byte
extern unk_858ff4:byte
extern unk_866c14:byte
extern unk_b6f081:byte
extern unk_b6f11c:byte
extern unk_b6f1a3:byte
extern unk_b6f1a4:byte
extern unk_b6f1a5:byte
extern unk_b6f1a8:byte
public _ZN11CPopulation9ManagePedEP4CPedRK7CVector
public loc_61200a
public loc_61203d
public loc_61204e
public loc_612055
public loc_612073
public loc_612080
public loc_612091
public loc_612094
public loc_6120d4
public loc_6120f2
public loc_61213b
public loc_6121c2
public loc_6121d7
public loc_6121db
public loc_6121f3
public loc_612202
public loc_612211
public loc_612226
public loc_61222f
.text segment byte public use32 'CODE'
_ZN11CPopulation9ManagePedEP4CPedRK7CVector:
push ecx
push esi
mov esi, dword ptr [esp + 0Ch]
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne near ptr loc_61222f
mov ecx, esi
call near ptr _ZN4CPed12CanBeDeletedEv
test al, al
je near ptr loc_61222f
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_61222f
mov eax, dword ptr [esi + 0FCh]
test eax, eax
je short loc_61200a
mov al, byte ptr [eax + 036h]
and al, 7
cmp al, 2
je near ptr loc_61222f
loc_61200a:
mov ecx, dword ptr [esi + 0750h]
mov eax, dword ptr [esi + 0530h]
push edi
mov edi, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
sub edi, ecx
cmp eax, 037h
jne short loc_612055
cmp edi, 07530h
jg short loc_61204e
call near ptr _ZN7CDarkel13FrenzyOnGoingEv
test al, al
je short loc_61203d
cmp edi, 03A98h
jg short loc_61204e
loc_61203d:
cmp edi, 01F40h
jle short loc_612055
call near ptr _ZN9CGangWars22GangWarFightingGoingOnEv
test al, al
je short loc_612055
loc_61204e:
or dword ptr [esi + 0470h], 8
loc_612055:
test byte ptr [esi + 0470h], 8
pop edi
je short loc_612073
mov eax, dword ptr [esi + 018h]
push eax
call near ptr _ZN18CVisibilityPlugins13GetClumpAlphaEP7RpClump
add esp, 4
test eax, eax
je near ptr loc_612226
loc_612073:
mov eax, dword ptr [esi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_612080
lea ecx, [esi + 4]
loc_612080:
test eax, eax
fld dword ptr [ecx]
mov ecx, dword ptr [esp + 010h]
fsub dword ptr [ecx]
je short loc_612091
add eax, 030h
jmp short loc_612094
loc_612091:
lea eax, [esi + 4]
loc_612094:
fld dword ptr [eax + 4]
mov eax, dword ptr [esi + 0598h]
cmp eax, 7
fsub dword ptr [ecx + 4]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fsqrt
fstp st(2)
fstp st(0)
fmul dword ptr [esi + 0790h]
fstp dword ptr [esp + 4]
jl short loc_6120d4
cmp eax, 010h
jg short loc_6120d4
fld dword ptr [esp + 4]
fsub dword ptr ds:[unk_858ca4]
fstp dword ptr [esp + 4]
jmp short loc_6120f2
loc_6120d4:
test dword ptr [esi + 0470h], 0400000h
je short loc_6120f2
mov eax, dword ptr [esi + 0590h]
test eax, eax
je short loc_6120f2
mov dword ptr [esp + 4], 0
loc_6120f2:
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_b6f11c]
fmul dword ptr ds:[unk_866c14]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_6121c2
test byte ptr [esi + 0470h], 040h
jne short loc_61213b
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_b6f11c]
fmul dword ptr ds:[unk_858ff4]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jnp near ptr loc_6121c2
loc_61213b:
call near ptr _ZN11CPopulation25PedCreationDistMultiplierEv
fmul dword ptr ds:[unk_858fe8]
fcomp dword ptr [esp + 4]
fnstsw ax
test ah, 5
jp near ptr loc_6121f3
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
cmp ecx, dword ptr [esi + 054Ch]
jbe short loc_6121d7
test al, al
jne short loc_6121db
movzx eax, byte ptr ds:[unk_b6f081]
imul eax, eax, 0238h
mov cx, word ptr [eax + unk_b6f1a8]
cmp cx, 7
je near ptr loc_61222f
cmp cx, 027h
je near ptr loc_61222f
cmp cx, 02Eh
je near ptr loc_61222f
mov cl, byte ptr [eax + unk_b6f1a4]
test cl, cl
jne near ptr loc_61222f
mov cl, byte ptr [eax + unk_b6f1a5]
test cl, cl
jne short loc_61222f
mov cl, byte ptr [eax + unk_b6f1a3]
test cl, cl
jne short loc_61222f
loc_6121c2:
mov ecx, esi
call near ptr _ZN7CEntity13GetIsOnScreenEv
test al, al
je short loc_612226
or dword ptr [esi + 0470h], 8
pop esi
pop ecx
ret
loc_6121d7:
test al, al
je short loc_61222f
loc_6121db:
cmp dword ptr [esi + 0598h], 6
je short loc_612202
add ecx, 0FA0h
mov dword ptr [esi + 054Ch], ecx
pop esi
pop ecx
ret
loc_6121f3:
cmp dword ptr [esi + 0598h], 6
jne short loc_612211
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
loc_612202:
add ecx, 02710h
mov dword ptr [esi + 054Ch], ecx
pop esi
pop ecx
ret
loc_612211:
mov edx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
add edx, 0FA0h
mov dword ptr [esi + 054Ch], edx
pop esi
pop ecx
ret
loc_612226:
push esi
call near ptr _ZN11CPopulation9RemovePedEP4CPed
add esp, 4
loc_61222f:
pop esi
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
