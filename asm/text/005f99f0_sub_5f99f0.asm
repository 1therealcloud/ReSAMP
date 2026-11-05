.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CEntitySeekPosCalculator@@6B@:byte
extern ??_7CTaskComplexMoveSeekEntity@@6B@:byte
extern CTaskComplexMoveSeekEntity__ctor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN12CTaskComplexD2Ev:near
extern _ZN7CEntity19CleanUpOldReferenceEPPS_:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5f99f0:near
extern sub_5f7540:near
extern unk_859e30:byte
extern unk_859e34:byte
public sub_5f99f0
public loc_5f9a30
public loc_5f9acc
public loc_5f9ae5
.text segment byte public use32 'CODE'
sub_5f99f0:
push -1
push offset _eh_handler_5f99f0
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 058h
mov eax, dword ptr [esp + 06Ch]
push ebx
push ebp
mov ebp, dword ptr [esp + 078h]
push esi
lea esi, [eax + 030h]
add eax, 0Ch
push edi
mov dword ptr [esp + 07Ch], eax
mov dword ptr [esp + 010h], 7
xor ebx, ebx
jmp short loc_5f9a30
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5f9a30:
mov edi, dword ptr [eax]
cmp edi, ebx
je near ptr loc_5f9ae5
mov eax, dword ptr ds:[unk_859e34]
mov ecx, dword ptr ds:[unk_859e30]
push 1
push 1
push eax
push ecx
push 040F00000h
push 03E8h
push 0C350h
push ebp
lea ecx, [esp + 03Ch]
call near ptr CTaskComplexMoveSeekEntity__ctor
lea ecx, [esp + 014h]
mov dword ptr [esp + 070h], ebx
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
push ebx
push -1
lea edx, [esi + 0Ch]
push edx
lea eax, [esp + 028h]
push eax
push edi
mov ecx, esi
mov byte ptr [esp + 084h], 1
call near ptr sub_5f7540
lea ecx, [esp + 014h]
mov byte ptr [esp + 070h], bl
mov dword ptr [esp + 014h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
mov dword ptr [esp + 01Ch], offset ??_7CTaskComplexMoveSeekEntity@@6B@
mov ecx, dword ptr [esp + 028h]
cmp ecx, ebx
mov dword ptr [esp + 070h], 3
je short loc_5f9acc
lea edx, [esp + 028h]
push edx
call near ptr _ZN7CEntity19CleanUpOldReferenceEPPS_
loc_5f9acc:
lea ecx, [esp + 01Ch]
mov dword ptr [esp + 05Ch], offset ??_7CEntitySeekPosCalculator@@6B@
mov dword ptr [esp + 070h], 0FFFFFFFFh
call near ptr _ZN12CTaskComplexD2Ev
loc_5f9ae5:
mov eax, dword ptr [esp + 07Ch]
mov ecx, dword ptr [esp + 010h]
add eax, 4
dec ecx
mov dword ptr [esp + 07Ch], eax
mov dword ptr [esp + 010h], ecx
jne near ptr loc_5f9a30
mov ecx, dword ptr [esp + 068h]
pop edi
pop esi
pop ebp
xor eax, eax
pop ebx
mov dword ptr fs:[0], ecx
add esp, 064h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
