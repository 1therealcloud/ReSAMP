.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CPlayerPed16GetPadFromPlayerEv:near
extern _ZN6CTimer12ms_fTimeStepE:byte
extern _ZNK4CPed8IsPlayerEv:near
extern __ftol2:near
extern sub_6784c0:near
extern sub_67ca40:near
extern unk_858b38:byte
extern unk_858c4c:byte
extern unk_8d2ef4:byte
public CTaskSimpleFall__m1C
public loc_67fb35
public loc_67fbca
public loc_67fbd8
public loc_67fbeb
public loc_67fbf3
.text segment byte public use32 'CODE'
CTaskSimpleFall__m1C:
push esi
mov esi, dword ptr [esp + 8]
or dword ptr [esi + 0528h], 8
mov edx, dword ptr [esi + 0474h]
or edx, 0100000h
push edi
mov edi, ecx
mov dword ptr [esi + 0474h], edx
mov al, byte ptr [edi + 8]
test al, al
je near ptr loc_67fbd8
test byte ptr [esi + 046Ch], 1
jne short loc_67fb35
test dword ptr [esi + 0470h], 080000h
je near ptr loc_67fbd8
loc_67fb35:
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr [edi + 01Ch]
cmp ecx, eax
jbe short loc_67fbca
sub ecx, eax
cmp ecx, dword ptr ds:[unk_8d2ef4]
mov dword ptr [edi + 01Ch], ecx
jbe near ptr loc_67fbf3
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
je near ptr loc_67fbf3
test byte ptr [esi + 0474h], 040h
jne short loc_67fbf3
cmp dword ptr [esi + 0530h], 03Fh
je short loc_67fbf3
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
test eax, eax
je short loc_67fbf3
mov ecx, esi
call near ptr _ZN10CPlayerPed16GetPadFromPlayerEv
cmp word ptr [eax + 010Eh], 0
jne short loc_67fbf3
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr ds:[unk_858b38]
fmul dword ptr ds:[unk_858c4c]
call near ptr __ftol2
mov ecx, dword ptr ds:[unk_8d2ef4]
sub ecx, eax
mov dword ptr [edi + 01Ch], ecx
pop edi
xor al, al
pop esi
ret 4
loc_67fbca:
mov dword ptr [edi + 01Ch], 0
pop edi
mov al, 1
pop esi
ret 4
loc_67fbd8:
mov ecx, dword ptr [edi + 014h]
test ecx, ecx
jne short loc_67fbeb
test al, al
jne short loc_67fbeb
push esi
mov ecx, edi
call near ptr sub_67ca40
loc_67fbeb:
push esi
mov ecx, edi
call near ptr sub_6784c0
loc_67fbf3:
pop edi
xor al, al
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
