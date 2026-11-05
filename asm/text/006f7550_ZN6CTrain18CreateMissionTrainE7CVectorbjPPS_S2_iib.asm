.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CModelInfo16ms_modelInfoPtrsE:byte
extern _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb:near
extern _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi:near
extern _ZN6CTrain20FindClosestTrackNodeE7CVectorPi:near
extern _ZN6CTrainC2Eih:near
extern _ZN6CWorld3AddEP7CEntity:near
extern _ZN6CWorld6RemoveEP7CEntity:near
extern _ZN7CEntity17RegisterReferenceEPPS_:near
extern _ZN7CMatrix12SetTranslateEfff:near
extern _ZN8CVehiclenwEj:near
extern _eh_handler_6f7550:near
extern _trainCarriageModels:byte
extern pTrackNodes:byte
extern sub_6f6cc0:near
extern unk_859040:byte
public _ZN6CTrain18CreateMissionTrainE7CVectorbjPPS_S2_iib
public loc_6f75ad
public loc_6f7614
public loc_6f763d
public loc_6f763f
public loc_6f76f9
public loc_6f771d
public loc_6f7729
public loc_6f775d
public loc_6f777f
public loc_6f77ae
public loc_6f77cd
public loc_6f77e9
public loc_6f77fd
public loc_6f7817
public loc_6f7836
public loc_6f7840
public loc_6f7856
public loc_6f7894
public loc_6f78a3
public loc_6f78b5
public loc_6f78b7
public loc_6f78c3
public loc_6f78de
.text segment byte public use32 'CODE'
_ZN6CTrain18CreateMissionTrainE7CVectorbjPPS_S2_iib:
push -1
push offset _eh_handler_6f7550
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
mov eax, dword ptr [esp + 07Ch]
push ebx
push ebp
xor ebp, ebp
cmp eax, ebp
push esi
push edi
mov dword ptr [esp + 014h], ebp
jge short loc_6f75ad
mov edx, dword ptr [esp + 070h]
lea eax, [esp + 090h]
push eax
mov eax, dword ptr [esp + 078h]
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [esp + 088h]
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], edx
call near ptr _ZN6CTrain20FindClosestTrackNodeE7CVectorPi
add esp, 010h
mov dword ptr [esp + 08Ch], eax
loc_6f75ad:
mov ecx, dword ptr [esp + 090h]
mov edx, dword ptr [ecx*4 + pTrackNodes]
lea eax, [eax + eax*4]
movzx eax, word ptr [edx + eax*2 + 6]
mov dword ptr [esp + 018h], eax
mov eax, dword ptr [esp + 080h]
shl eax, 6
fild dword ptr [esp + 018h]
add eax, offset _trainCarriageModels
mov ecx, dword ptr [eax]
xor edi, edi
cmp ecx, ebp
fmul dword ptr ds:[unk_859040]
fstp dword ptr [esp + 010h]
je near ptr loc_6f7836
mov bl, byte ptr [esp + 094h]
mov cl, byte ptr [esp + 07Ch]
and bl, 1
and cl, 1
shl bl, 5
shl cl, 6
mov esi, eax
mov byte ptr [esp + 080h], cl
mov dword ptr [esp + 018h], eax
loc_6f7614:
push 06ACh
call near ptr _ZN8CVehiclenwEj
add esp, 4
mov dword ptr [esp + 01Ch], eax
cmp eax, ebp
mov dword ptr [esp + 068h], ebp
je short loc_6f763d
mov ecx, dword ptr [esi]
push 4
push ecx
mov ecx, eax
call near ptr _ZN6CTrainC2Eih
mov esi, eax
jmp short loc_6f763f
loc_6f763d:
xor esi, esi
loc_6f763f:
mov ecx, dword ptr [esi + 014h]
push ebp
push ebp
push ebp
mov dword ptr [esp + 074h], 0FFFFFFFFh
call near ptr _ZN7CMatrix12SetTranslateEfff
mov dl, byte ptr [esi + 036h]
mov ax, word ptr [esp + 08Ch]
mov ecx, dword ptr [esp + 010h]
and dl, 7
or dl, 020h
mov word ptr [esi + 05A0h], ax
mov al, byte ptr [esi + 05B8h]
mov byte ptr [esi + 036h], dl
mov dl, byte ptr [esi + 0428h]
and al, 0DFh
or dl, 8
or al, bl
mov byte ptr [esi + 0428h], dl
mov dl, byte ptr [esp + 080h]
and al, 0BFh
or al, dl
mov dl, byte ptr [esp + 090h]
mov dword ptr [esi + 05A8h], ecx
mov cl, byte ptr [esp + 094h]
test cl, cl
mov byte ptr [esi + 05B8h], al
mov byte ptr [esi + 05C0h], dl
je short loc_6f771d
and al, 07Fh
cmp edi, ebp
mov byte ptr [esi + 05B8h], al
jne short loc_6f7729
mov eax, dword ptr [esi + 014h]
cmp eax, ebp
je short loc_6f76f9
mov ecx, dword ptr [esp + 070h]
mov dword ptr [eax + 030h], ecx
mov edx, dword ptr [esi + 014h]
mov eax, dword ptr [esp + 074h]
mov dword ptr [edx + 034h], eax
mov ecx, dword ptr [esi + 014h]
mov edx, dword ptr [esp + 078h]
mov dword ptr [ecx + 038h], edx
mov ecx, esi
call near ptr sub_6f6cc0
mov dword ptr [esi + 05ACh], ebp
jmp near ptr loc_6f777f
loc_6f76f9:
mov ecx, dword ptr [esp + 074h]
mov eax, dword ptr [esp + 070h]
mov edx, dword ptr [esp + 078h]
mov dword ptr [esi + 8], ecx
mov ecx, esi
mov dword ptr [esi + 4], eax
mov dword ptr [esi + 0Ch], edx
call near ptr sub_6f6cc0
mov dword ptr [esi + 05ACh], ebp
jmp short loc_6f777f
loc_6f771d:
cmp edi, ebp
jne short loc_6f7729
mov dword ptr [esi + 05ACh], ebp
jmp short loc_6f777f
loc_6f7729:
mov al, byte ptr [esp + 07Ch]
test al, al
je short loc_6f775d
movsx eax, word ptr [esi + 022h]
mov ecx, dword ptr [eax*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [ecx + 014h]
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
fld st(0)
fchs
fstp dword ptr [esi + 05ACh]
fld dword ptr [esp + 010h]
fsub st(0), st(1)
fstp dword ptr [esp + 010h]
fstp st(0)
jmp short loc_6f777f
loc_6f775d:
movsx edx, word ptr [edi + 022h]
mov eax, dword ptr [edx*4 + _ZN10CModelInfo16ms_modelInfoPtrsE]
mov eax, dword ptr [eax + 014h]
fld dword ptr [eax + 010h]
fsub dword ptr [eax + 4]
fst dword ptr [esi + 05ACh]
fadd dword ptr [esp + 010h]
fstp dword ptr [esp + 010h]
loc_6f777f:
mov eax, dword ptr [esp + 014h]
mov dl, byte ptr [esi + 05B8h]
mov dword ptr [esp + eax*4 + 020h], esi
inc eax
cmp edi, ebp
mov dword ptr [esp + 014h], eax
jne short loc_6f77ae
mov eax, dword ptr [esp + 084h]
or dl, 8
cmp eax, ebp
mov byte ptr [esi + 05B8h], dl
je short loc_6f77cd
mov dword ptr [eax], esi
jmp short loc_6f77cd
loc_6f77ae:
mov cl, byte ptr [esi + 042Ah]
and dl, 0F7h
or cl, 2
mov byte ptr [esi + 05B8h], dl
mov byte ptr [esi + 042Ah], cl
and byte ptr [edi + 05B8h], 0EFh
loc_6f77cd:
mov dl, byte ptr [esi + 05B8h]
mov eax, dword ptr [esp + 088h]
or dl, 010h
cmp eax, ebp
mov byte ptr [esi + 05B8h], dl
je short loc_6f77e9
mov dword ptr [eax], esi
loc_6f77e9:
cmp edi, ebp
lea eax, [esi + 05D0h]
mov dword ptr [eax], edi
je short loc_6f77fd
push eax
mov ecx, edi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6f77fd:
cmp edi, ebp
mov dword ptr [esi + 05D4h], ebp
je short loc_6f7817
lea eax, [edi + 05D4h]
push eax
mov ecx, esi
mov dword ptr [eax], esi
call near ptr _ZN7CEntity17RegisterReferenceEPPS_
loc_6f7817:
mov edx, dword ptr [esi]
mov ecx, esi
call dword ptr [edx + 028h]
mov edi, esi
mov esi, dword ptr [esp + 018h]
mov eax, dword ptr [esi + 4]
add esi, 4
cmp eax, ebp
mov dword ptr [esp + 018h], esi
jne near ptr loc_6f7614
loc_6f7836:
mov esi, dword ptr [esp + 014h]
dec esi
cmp esi, ebp
jl short loc_6f7856
nop
loc_6f7840:
mov edi, dword ptr [esp + esi*4 + 020h]
push edi
call near ptr _ZN6CWorld6RemoveEP7CEntity
push edi
call near ptr _ZN6CWorld3AddEP7CEntity
add esp, 8
dec esi
jns short loc_6f7840
loc_6f7856:
mov esi, dword ptr [esp + 084h]
mov eax, dword ptr [esi]
cmp word ptr [eax + 022h], 01C1h
je short loc_6f7894
push ebp
push ebp
push ebp
push -1
push 1
push eax
call near ptr _ZN11CPopulation11AddPedInCarEP8CVehiclebiibb
mov eax, dword ptr [esi]
add esp, 018h
cmp eax, ebp
je short loc_6f7894
mov eax, dword ptr [eax + 0460h]
cmp eax, ebp
je short loc_6f7894
mov ecx, dword ptr [eax + 047Ch]
push 6
call near ptr _ZN16CPedIntelligence23SetPedDecisionMakerTypeEi
loc_6f7894:
mov eax, dword ptr [esi]
mov ecx, eax
xor dl, dl
cmp ecx, ebp
je short loc_6f78b7
mov esi, 021Ah
loc_6f78a3:
cmp word ptr [ecx + 022h], si
je short loc_6f78b5
mov ecx, dword ptr [ecx + 05D4h]
cmp ecx, ebp
jne short loc_6f78a3
jmp short loc_6f78b7
loc_6f78b5:
mov dl, 1
loc_6f78b7:
cmp eax, ebp
je short loc_6f78de
and dl, 1
mov cl, dl
shl cl, 2
loc_6f78c3:
mov dl, byte ptr [eax + 05B9h]
and dl, 0FBh
or dl, cl
mov byte ptr [eax + 05B9h], dl
mov eax, dword ptr [eax + 05D4h]
cmp eax, ebp
jne short loc_6f78c3
loc_6f78de:
mov ecx, dword ptr [esp + 060h]
pop edi
pop esi
pop ebp
mov dword ptr fs:[0], ecx
pop ebx
add esp, 05Ch
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
