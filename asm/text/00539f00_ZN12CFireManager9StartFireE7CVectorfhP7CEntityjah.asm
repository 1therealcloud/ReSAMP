.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_:near
extern _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag:near
extern _ZN6CTimer22m_snTimeInMillisecondsE:byte
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern __ftol2:near
extern _rand:near
extern fOne:byte
extern unk_858c54:byte
extern unk_858c7c:byte
extern unk_863a40:byte
extern unk_b728e0:byte
public _ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah
public loc_539f42
public loc_539f46
public loc_539f5f
public loc_539fb8
public loc_539fd0
public loc_539fea
public loc_53a006
public loc_53a01d
public loc_53a031
public loc_53a03c
.text segment byte public use32 'CODE'
_ZN12CFireManager9StartFireE7CVectorfhP7CEntityjah:
push ecx
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, dword ptr [esp + 01Ch]
push 0
push 0
lea eax, [esp + 014h]
push eax
push edi
mov esi, ecx
mov ecx, dword ptr [esp + 024h]
push ebp
push ecx
call near ptr _ZN11CWaterLevel20GetWaterLevelNoWavesEfffPfS0_S0_
add esp, 018h
test al, al
je short loc_539f42
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esp + 01Ch]
fnstsw ax
test ah, 041h
jne short loc_539f42
pop edi
pop esi
xor eax, eax
pop ebp
pop ecx
ret 024h
loc_539f42:
xor eax, eax
mov ecx, esi
loc_539f46:
test byte ptr [ecx], 3
je short loc_539f5f
inc eax
add ecx, 028h
cmp eax, 03Ch
jl short loc_539f46
xor esi, esi
pop edi
mov eax, esi
pop esi
pop ebp
pop ecx
ret 024h
loc_539f5f:
lea edx, [eax + eax*4]
lea esi, [esi + edx*8]
test esi, esi
je near ptr loc_53a03c
mov al, byte ptr [esi]
mov edx, dword ptr [esp + 014h]
push ebx
lea ebx, [esi + 4]
mov ecx, ebx
mov dword ptr [ecx], edx
and al, 0FDh
or al, 015h
mov dword ptr [ecx + 4], ebp
mov byte ptr [esi], al
mov dword ptr [ecx + 8], edi
call near ptr _rand
mov dword ptr [esp + 018h], eax
fild dword ptr [esp + 018h]
mov eax, dword ptr [esp + 030h]
test eax, eax
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_863a40]
fadd dword ptr ds:[fOne]
fild dword ptr [esp + 030h]
jge short loc_539fb8
fadd dword ptr ds:[unk_858c54]
loc_539fb8:
mov ecx, dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
fmulp st(1), st(0)
test ecx, ecx
fild dword ptr ds:[_ZN6CTimer22m_snTimeInMillisecondsE]
jge short loc_539fd0
fadd dword ptr ds:[unk_858c54]
loc_539fd0:
faddp st(1), st(0)
call near ptr __ftol2
mov ecx, dword ptr [esi + 010h]
test ecx, ecx
lea edi, [esi + 010h]
mov dword ptr [esi + 018h], eax
je short loc_539fea
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_539fea:
mov cl, byte ptr [esi]
and cl, 0F7h
mov dword ptr [edi], 0
lea edi, [esi + 014h]
mov byte ptr [esi], cl
mov ecx, dword ptr [edi]
test ecx, ecx
je short loc_53a006
push edi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_53a006:
mov ecx, dword ptr [esp + 02Ch]
movsx eax, byte ptr [esp + 034h]
mov dword ptr [edi], ecx
mov edx, dword ptr ds:[unk_b728e0]
cmp eax, edx
jl short loc_53a01d
mov eax, edx
loc_53a01d:
test ecx, ecx
mov byte ptr [esi + 020h], al
mov dword ptr [esi + 01Ch], 03F800000h
je short loc_53a031
push edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_53a031:
push 0
push ebx
mov ecx, esi
call near ptr _ZN5CFire22CreateFxSysForStrengthEP5RwV3dP11RwMatrixTag
pop ebx
loc_53a03c:
pop edi
mov eax, esi
pop esi
pop ebp
pop ecx
ret 024h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
