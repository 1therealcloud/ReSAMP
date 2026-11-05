.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CVector__MagnitudeSqr:near
extern CVector__OperatorMinus:near
extern _CEvent_85B070__constructor:near
extern _CEvent_85B070__destructor:near
extern _CSurfaceData__isPavement:near
extern _ZN10CGameLogic17LaRiotsActiveHereEv:near
extern _ZN10CStreaming10IsVeryBusyEv:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN6CWorld13PlayerInFocusE:byte
extern _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb:near
extern _ZN6CWorld7PlayersE:byte
extern _ZNK11CEventGroup14GetEventOfTypeEi:near
extern _ZNK12CTaskManager13GetActiveTaskEv:near
extern _ZNK16CPedIntelligence14FindTaskByTypeEi:near
extern _eh_handler_66fda0:near
extern fZero:byte
extern g_surfaceInfos:byte
extern sub_66aed0:near
extern sub_66af60:near
extern unk_863244:byte
extern unk_86fcd4:byte
public sub_66fda0
public loc_66fe42
public loc_66fe6c
public loc_66fe73
public loc_66fe80
public loc_66ffa6
public loc_670042
public loc_670046
public loc_67004a
public loc_670053
public loc_670055
public loc_67006a
.text segment byte public use32 'CODE'
sub_66fda0:
push -1
push offset _eh_handler_66fda0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 038h
push ebx
push ebp
mov ebp, dword ptr [esp + 050h]
movzx eax, byte ptr [ebp + 0BAh]
push esi
push edi
mov ebx, ecx
push eax
mov ecx, offset g_surfaceInfos
mov dword ptr [esp + 014h], ebx
call near ptr _CSurfaceData__isPavement
test al, al
je near ptr loc_670053
cmp dword ptr [ebx + 0Ch], 4
jg near ptr loc_670053
movzx ecx, byte ptr ds:[_ZN6CWorld13PlayerInFocusE]
imul ecx, ecx, 0190h
mov eax, dword ptr [ecx + _ZN6CWorld7PlayersE]
mov edx, dword ptr [eax + 046Ch]
test dh, 1
mov ecx, dword ptr [eax + 058Ch]
je short loc_66fe42
test ecx, ecx
je short loc_66fe42
fld dword ptr [ecx + 04Ch]
fld dword ptr [ecx + 048h]
fld dword ptr [ecx + 044h]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fcomp dword ptr ds:[unk_863244]
fstp st(0)
fnstsw ax
fstp st(0)
test ah, 041h
fstp st(0)
je near ptr loc_670053
loc_66fe42:
call near ptr _ZN10CStreaming10IsVeryBusyEv
test al, al
jne near ptr loc_670053
call near ptr _ZN10CGameLogic17LaRiotsActiveHereEv
test al, al
jne near ptr loc_670053
mov eax, dword ptr [ebp + 014h]
test eax, eax
je short loc_66fe6c
add eax, 030h
mov dword ptr [esp + 058h], eax
jmp short loc_66fe73
loc_66fe6c:
lea edx, [ebp + 4]
mov dword ptr [esp + 058h], edx
loc_66fe73:
mov eax, dword ptr [ebp + 047Ch]
mov dword ptr [esp + 014h], eax
xor edi, edi
nop
loc_66fe80:
mov ecx, dword ptr [esp + 014h]
mov esi, dword ptr [ecx + edi*4 + 0130h]
inc edi
test esi, esi
mov dword ptr [esp + 01Ch], edi
je near ptr loc_67004a
movzx edx, byte ptr [esi + 0BAh]
push edx
mov ecx, offset g_surfaceInfos
call near ptr _CSurfaceData__isPavement
test al, al
je near ptr loc_67004a
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
test eax, eax
je near ptr loc_67004a
mov eax, dword ptr [esi + 047Ch]
lea ecx, [eax + 4]
call near ptr _ZNK12CTaskManager13GetActiveTaskEv
mov edx, dword ptr [eax]
mov ecx, eax
call dword ptr [edx + 010h]
mov edx, dword ptr [ebx]
mov ecx, ebx
mov dword ptr [esp + 018h], eax
call dword ptr [edx + 010h]
mov ecx, dword ptr [esp + 018h]
cmp ecx, eax
jne near ptr loc_670046
mov ecx, dword ptr [ebp + 047Ch]
push 04B4h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne near ptr loc_670046
mov ecx, dword ptr [esi + 047Ch]
push 04B4h
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne near ptr loc_670046
mov eax, dword ptr [ebp + 047Ch]
push 013h
lea ecx, [eax + 068h]
call near ptr _ZNK11CEventGroup14GetEventOfTypeEi
test eax, eax
jne near ptr loc_670046
mov eax, dword ptr [esi + 047Ch]
push 013h
lea ecx, [eax + 068h]
call near ptr _ZNK11CEventGroup14GetEventOfTypeEi
test eax, eax
jne near ptr loc_670046
mov ecx, dword ptr [ebp + 047Ch]
push 04BFh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne near ptr loc_670046
mov ecx, dword ptr [esi + 047Ch]
push 04BFh
call near ptr _ZNK16CPedIntelligence14FindTaskByTypeEi
test eax, eax
jne near ptr loc_670046
mov ebx, dword ptr [esp + 010h]
push esi
push ebp
mov ecx, ebx
call near ptr sub_66aed0
test al, al
je near ptr loc_67004a
mov ebx, dword ptr [esi + 014h]
test ebx, ebx
lea edi, [ebx + 030h]
jne short loc_66ffa6
lea edi, [esi + 4]
loc_66ffa6:
mov eax, dword ptr [esp + 058h]
push eax
push edi
lea ecx, [esp + 028h]
call near ptr CVector__OperatorMinus
lea ecx, [esp + 020h]
call near ptr CVector__MagnitudeSqr
fld dword ptr ds:[unk_86fcd4]
fmul dword ptr ds:[unk_86fcd4]
fcompp
fnstsw ax
test ah, 041h
jne short loc_670042
mov eax, dword ptr [ebp + 014h]
fld dword ptr [esp + 024h]
fmul dword ptr [eax + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr [eax + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [eax + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 041h
jne short loc_670042
fld dword ptr [esp + 024h]
fmul dword ptr [ebx + 014h]
fld dword ptr [esp + 028h]
fmul dword ptr [ebx + 018h]
faddp st(1), st(0)
fld dword ptr [esp + 020h]
fmul dword ptr [ebx + 010h]
faddp st(1), st(0)
fcomp dword ptr ds:[fZero]
fnstsw ax
test ah, 5
jp short loc_670042
mov ecx, dword ptr [esp + 058h]
push 0
push 0
push 0
push 1
push 0
push 0
push 1
push edi
push ecx
call near ptr _ZN6CWorld21GetIsLineOfSightClearERK7CVectorS2_bbbbbbb
add esp, 024h
test al, al
jne short loc_67006a
loc_670042:
mov edi, dword ptr [esp + 01Ch]
loc_670046:
mov ebx, dword ptr [esp + 010h]
loc_67004a:
cmp edi, 010h
jl near ptr loc_66fe80
loc_670053:
xor al, al
loc_670055:
mov ecx, dword ptr [esp + 048h]
pop edi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 044h
ret 4
loc_67006a:
push esi
push 1
lea ecx, [esp + 03Ch]
call near ptr _CEvent_85B070__constructor
mov eax, dword ptr [ebp + 047Ch]
push 0
lea edx, [esp + 038h]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 058h], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
push ebp
push 0
lea ecx, [esp + 028h]
call near ptr _CEvent_85B070__constructor
mov eax, dword ptr [esi + 047Ch]
push 0
lea ecx, [esp + 024h]
push ecx
lea ecx, [eax + 068h]
mov byte ptr [esp + 058h], 1
call near ptr _ZN11CEventGroup3AddER6CEventb
mov edi, dword ptr [esp + 010h]
push ebp
mov ecx, edi
call near ptr sub_66af60
push esi
mov ecx, edi
call near ptr sub_66af60
lea ecx, [esp + 020h]
mov byte ptr [esp + 050h], 0
call near ptr _CEvent_85B070__destructor
lea ecx, [esp + 034h]
mov dword ptr [esp + 050h], 0FFFFFFFFh
call near ptr _CEvent_85B070__destructor
mov al, 1
jmp near ptr loc_670055
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
