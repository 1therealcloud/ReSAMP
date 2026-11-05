.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CEventDeath__ctor:near
extern _CEvent_85ADC0__destructor:near
extern _ZN11CEventGroup3AddER6CEventb:near
extern _ZN4CPed11SetPedStateE9ePedState:near
extern _ZNK4CPed8IsPlayerEv:near
extern _eh_handler_6397e0:near
extern sub_637520:near
public CTaskSimpleDie__m1C
public loc_63983a
public loc_639886
public loc_6398db
.text segment byte public use32 'CODE'
CTaskSimpleDie__m1C:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_6397e0
push eax
mov dword ptr fs:[0], esp
sub esp, 014h
push esi
mov esi, dword ptr [esp + 028h]
push edi
mov edi, ecx
or dword ptr [esi + 0528h], 8
mov al, byte ptr [edi + 020h]
mov cl, 1
db 084h,0C1h ; test cl, al
jne short loc_63983a
cmp dword ptr [edi + 0Ch], 0BFh
je short loc_63983a
mov eax, dword ptr [edi + 024h]
test eax, eax
jne near ptr loc_6398db
push esi
mov ecx, edi
call near ptr sub_637520
push 036h
mov ecx, esi
call near ptr _ZN4CPed11SetPedStateE9ePedState
jmp near ptr loc_6398db
loc_63983a:
or dword ptr [esi + 0478h], 020h
test byte ptr [edi + 020h], 2
jne near ptr loc_6398db
mov eax, dword ptr [esi + 040h]
test ah, 1
jne short loc_639886
test byte ptr [esi + 01Ch], cl
je short loc_639886
test ah, 020h
jne short loc_639886
test byte ptr [esi + 046Ch], cl
je short loc_6398db
mov eax, dword ptr [esi + 0568h]
test eax, eax
je short loc_639886
mov ecx, esi
call near ptr _ZNK4CPed8IsPlayerEv
test al, al
jne short loc_639886
mov eax, dword ptr [esi + 0568h]
test byte ptr [eax + 040h], 4
je short loc_6398db
loc_639886:
cmp dword ptr [edi + 0Ch], 08Ch
sete cl
push ecx
lea ecx, [esp + 0Ch]
call near ptr CEventDeath__ctor
mov eax, dword ptr [esi + 047Ch]
push 0
lea edx, [esp + 0Ch]
push edx
lea ecx, [eax + 068h]
mov dword ptr [esp + 02Ch], 0
call near ptr _ZN11CEventGroup3AddER6CEventb
or byte ptr [edi + 020h], 2
mov eax, dword ptr [esi + 0478h]
and eax, 0FFFFFFDFh
lea ecx, [esp + 8]
mov dword ptr [esi + 0478h], eax
mov dword ptr [esp + 024h], 0FFFFFFFFh
call near ptr _CEvent_85ADC0__destructor
loc_6398db:
mov ecx, dword ptr [esp + 01Ch]
pop edi
xor al, al
pop esi
mov dword ptr fs:[0], ecx
add esp, 020h
ret 4
.text ends
end
