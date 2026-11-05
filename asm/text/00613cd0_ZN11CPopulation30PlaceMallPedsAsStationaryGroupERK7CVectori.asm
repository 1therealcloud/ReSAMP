.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc:near
extern _ZN5CGame8currAreaE:byte
extern _ZNK15CPedGroupPlacer10PlaceGroupE8ePedTypeiRK7CVectori:near
extern __ftol2:near
extern _rand:near
extern unk_858b14:byte
extern unk_86c6c4:byte
extern unk_86c6c8:byte
public _ZN11CPopulation30PlaceMallPedsAsStationaryGroupERK7CVectori
public loc_613d52
.text segment byte public use32 'CODE'
_ZN11CPopulation30PlaceMallPedsAsStationaryGroupERK7CVectori:
mov eax, dword ptr ds:[_ZN5CGame8currAreaE]
sub esp, 8
cmp eax, 4
jne short loc_613d52
push ebx
push esi
push edi
push 0
push 0
push 1
push 0
push -1
push -1
push -1
push 0
push 0
call near ptr _ZN11CPopulation24ChooseCivilianOccupationEbbiiibbbPc
mov eax, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov ebx, dword ptr [eax + 028h]
mov esi, dword ptr ds:[unk_86c6c8]
mov edi, dword ptr ds:[unk_86c6c4]
add esp, 024h
call near ptr _rand
mov ecx, dword ptr [esp + 018h]
and eax, 0FFFFh
mov dword ptr [esp + 0Ch], eax
fild dword ptr [esp + 0Ch]
sub esi, edi
mov dword ptr [esp + 0Ch], esi
push 2
fmul dword ptr ds:[unk_858b14]
push ecx
fild dword ptr [esp + 014h]
fmul st(0), st(1)
call near ptr __ftol2
fstp st(0)
add eax, edi
push eax
push ebx
lea ecx, [esp + 020h]
call near ptr _ZNK15CPedGroupPlacer10PlaceGroupE8ePedTypeiRK7CVectori
pop edi
pop esi
pop ebx
loc_613d52:
add esp, 8
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
