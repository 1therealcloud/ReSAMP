.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPlaceable__SetPositionVector:near
extern _Z19GetEventGlobalGroupv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector:near
extern _ZN16CEventSoundQuietD2Ev:near
extern _ZN7CEntity11GetColModelEv:near
extern _ZN7CEntity13UpdateRwFrameEv:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZN7CObject14nNoTempObjectsE:byte
extern _ZN9CPhysical15AddToMovingListEv:near
extern _ZN9CPhysical20RemoveFromMovingListEv:near
extern _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag:near
extern _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag:near
extern _eh_handler_6930f0:near
extern _rand:near
extern fOne:byte
extern unk_858b10:byte
extern unk_858c58:byte
extern unk_858c7c:byte
extern unk_859934:byte
public sub_6930f0
public loc_69317e
public loc_69319f
public loc_6931c1
public loc_6931d1
public loc_6932af
public loc_6932b6
public loc_6932e5
public loc_69335c
public loc_6933b3
public loc_6933b6
public loc_69340b
public loc_693413
public loc_69341a
public loc_69341b
public loc_69342a
.text segment byte public use32 'CODE'
sub_6930f0:
push -1
push offset _eh_handler_6930f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 040h
mov eax, dword ptr [ecx + 8]
test eax, eax
push esi
lea esi, [ecx + 8]
mov dword ptr [esp + 8], esi
je near ptr loc_69342a
push edi
or dword ptr [eax + 01Ch], 1
mov edi, dword ptr [esi]
mov al, byte ptr [edi + 036h]
and al, 7
cmp al, 4
mov byte ptr [esp + 0Bh], 0
jne near ptr loc_69341b
mov eax, dword ptr [edi + 040h]
test al, 4
push ebp
mov ebp, dword ptr [esp + 05Ch]
mov dword ptr [edi + 0128h], ebp
je short loc_69319f
mov cl, byte ptr [esp + 060h]
test cl, cl
je short loc_69319f
mov eax, dword ptr [edi + 0140h]
test ah, 020h
jne near ptr loc_6932af
mov al, byte ptr [edi + 013Ch]
cmp al, 2
je near ptr loc_6932af
cmp al, 6
je near ptr loc_6932af
cmp al, 3
je short loc_69317e
inc word ptr ds:[_ZN7CObject14nNoTempObjectsE]
loc_69317e:
mov eax, dword ptr [edi + 01Ch]
and eax, 0FFFFFF7Eh
mov byte ptr [edi + 013Ch], 3
mov dword ptr [edi + 0150h], 0
mov dword ptr [edi + 01Ch], eax
jmp near ptr loc_6932e5
loc_69319f:
and eax, 0FDFFFFFFh
mov dword ptr [edi + 040h], eax
mov al, byte ptr [esp + 060h]
test al, al
je near ptr loc_6932b6
mov eax, dword ptr [edi + 01Ch]
test al, 4
jne short loc_6931c1
test eax, 040000h
je short loc_6931d1
loc_6931c1:
mov edx, dword ptr [edi]
push 0
mov ecx, edi
call dword ptr [edx + 010h]
mov ecx, edi
call near ptr _ZN9CPhysical15AddToMovingListEv
loc_6931d1:
lea eax, [ebp + 044h]
mov edx, dword ptr [eax]
lea esi, [edi + 044h]
mov ecx, esi
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
push ebx
mov dword ptr [ecx + 8], eax
mov ebx, dword ptr [ebp + 014h]
call near ptr _rand
mov dword ptr [esp + 060h], eax
fild dword ptr [esp + 060h]
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_858b10]
fadd dword ptr ds:[unk_858b10]
fld st(0)
fmul dword ptr [ebx + 018h]
fld st(1)
fmul dword ptr [ebx + 014h]
fxch st(2)
fmul dword ptr [ebx + 010h]
fadd dword ptr [esi]
fstp dword ptr [esi]
fxch st(1)
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
mov ebx, dword ptr [ebp + 014h]
call near ptr _rand
mov dword ptr [esp + 060h], eax
fild dword ptr [esp + 060h]
push 0
mov ecx, edi
fmul dword ptr ds:[unk_858c7c]
fmul dword ptr ds:[unk_859934]
fsub dword ptr ds:[unk_858b10]
fld st(0)
fmul dword ptr [ebx + 8]
fld st(1)
fmul dword ptr [ebx + 4]
fxch st(2)
fmul dword ptr [ebx]
fadd dword ptr [esi]
fstp dword ptr [esi]
fxch st(1)
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
mov eax, dword ptr [ebp + 014h]
fld dword ptr [eax + 028h]
fmul dword ptr ds:[unk_858c58]
fld dword ptr [eax + 024h]
fmul dword ptr ds:[unk_858c58]
fld dword ptr [eax + 020h]
fmul dword ptr ds:[unk_858c58]
fadd dword ptr [esi]
fstp dword ptr [esi]
fadd dword ptr [esi + 4]
fstp dword ptr [esi + 4]
fadd dword ptr [esi + 8]
fstp dword ptr [esi + 8]
mov edx, dword ptr [edi]
call dword ptr [edx + 034h]
test al, al
mov esi, dword ptr [esp + 014h]
pop ebx
je short loc_6932e5
loc_6932af:
mov byte ptr [esp + 0Fh], 1
jmp short loc_6932e5
loc_6932b6:
mov dword ptr [esp + 014h], 0
mov ecx, dword ptr [esp + 014h]
lea eax, [edi + 044h]
mov dword ptr [eax], ecx
mov dword ptr [esp + 018h], 0
mov edx, dword ptr [esp + 018h]
mov dword ptr [esp + 01Ch], 0
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], edx
mov dword ptr [eax + 8], ecx
loc_6932e5:
mov eax, dword ptr [edi + 0140h]
test ah, 020h
je short loc_69335c
mov eax, dword ptr [ebp + 0480h]
test eax, eax
je short loc_69335c
mov al, byte ptr [esp + 060h]
test al, al
je short loc_69335c
lea edx, [esp + 014h]
push edx
push -1
push 042700000h
push ebp
lea ecx, [esp + 030h]
mov dword ptr [esp + 024h], 0
mov dword ptr [esp + 028h], 0
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN16CEventSoundQuietC2EP7CEntityfiR7CVector
lea eax, [esp + 020h]
push 0
push eax
mov dword ptr [esp + 05Ch], 0
call near ptr _Z19GetEventGlobalGroupv
mov ecx, eax
call near ptr _ZN11CEventGroup3AddER6CEventb
lea ecx, [esp + 020h]
mov dword ptr [esp + 054h], 0FFFFFFFFh
call near ptr _ZN16CEventSoundQuietD2Ev
loc_69335c:
mov al, byte ptr [esp + 0Fh]
test al, al
je near ptr loc_69341a
mov dword ptr [esp + 014h], 0
mov edx, dword ptr [esp + 014h]
lea ecx, [edi + 044h]
mov dword ptr [ecx], edx
mov dword ptr [esp + 018h], 0
mov eax, dword ptr [esp + 018h]
mov dword ptr [ecx + 4], eax
mov eax, dword ptr [edi]
mov dword ptr [esp + 01Ch], 0
mov edx, dword ptr [esp + 01Ch]
mov dword ptr [ecx + 8], edx
push 1
mov ecx, edi
call dword ptr [eax + 010h]
mov ecx, edi
call near ptr _ZN9CPhysical20RemoveFromMovingListEv
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_6933b3
lea ebp, [eax + 030h]
jmp short loc_6933b6
loc_6933b3:
add ebp, 4
loc_6933b6:
mov ecx, dword ptr [ebp]
mov edx, dword ptr [ebp + 4]
mov eax, dword ptr [ebp + 8]
mov dword ptr [esp + 014h], ecx
mov ecx, edi
mov dword ptr [esp + 018h], edx
mov dword ptr [esp + 01Ch], eax
call near ptr _ZN7CEntity11GetColModelEv
fld dword ptr [esp + 01Ch]
fsub dword ptr ds:[fOne]
lea ecx, [esp + 014h]
push ecx
mov ecx, edi
fsub dword ptr [eax + 8]
fstp dword ptr [esp + 020h]
call near ptr CPlaceable__SetPositionVector
mov eax, dword ptr [edi + 018h]
test eax, eax
je short loc_693413
mov eax, dword ptr [eax + 4]
mov ecx, dword ptr [edi + 014h]
add eax, 010h
test ecx, ecx
push eax
je short loc_69340b
call near ptr _ZNK7CMatrix14UpdateRwMatrixEP11RwMatrixTag
jmp short loc_693413
loc_69340b:
lea ecx, [edi + 4]
call near ptr _ZNK16CSimpleTransform14UpdateRwMatrixEP11RwMatrixTag
loc_693413:
mov ecx, edi
call near ptr _ZN7CEntity13UpdateRwFrameEv
loc_69341a:
pop ebp
loc_69341b:
mov ecx, dword ptr [esi]
push esi
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
mov dword ptr [esi], 0
pop edi
loc_69342a:
mov ecx, dword ptr [esp + 044h]
pop esi
mov dword ptr fs:[0], ecx
add esp, 04Ch
ret 8
db 090h,090h,090h,090h
.text ends
end
