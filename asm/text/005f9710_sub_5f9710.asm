.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z:near
extern ??1CTaskSimpleWaitUntilAreaCodesMatch@@UAE@XZ:near
extern ??_7CTaskSimpleWaitForMatchingLeaderAreaCodes@@6B@:byte
extern ?processPed@CTaskSimpleWaitForMatchingLeaderAreaCodes@@QAE_NPAVCPed@@@Z:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5f9710:near
extern sub_5f7540:near
public sub_5f9710
public loc_5f9760
public loc_5f97ab
public loc_5f97ea
public loc_5f9807
public loc_5f9821
.text segment byte public use32 'CODE'
sub_5f9710:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_5f9710
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 050h
mov eax, dword ptr [ebp + 0Ch]
mov ecx, dword ptr [eax + 028h]
push ebx
push esi
xor ebx, ebx
cmp ecx, ebx
push edi
lea edi, [eax + 030h]
mov dword ptr [esp + 014h], ecx
je near ptr loc_5f9821
add eax, 0Ch
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], 7
jmp short loc_5f9760
db 08Dh,0A4h,024h,00h,00h,00h,00h ; lea esp, [esp]
loc_5f9760:
mov esi, dword ptr [eax]
cmp esi, ebx
je near ptr loc_5f9807
mov eax, dword ptr [esi + 046Ch]
test ah, 1
jne near ptr loc_5f9807
push ecx
lea ecx, [esp + 024h]
call near ptr ??0CTaskSimpleWaitUntilAreaCodesMatch@@QAE@PAVCEntity@@@Z
mov dword ptr [esp + 020h], offset ??_7CTaskSimpleWaitForMatchingLeaderAreaCodes@@6B@
mov byte ptr [esp + 044h], bl
mov byte ptr [esp + 054h], bl
push esi
lea ecx, [esp + 024h]
mov dword ptr [esp + 068h], ebx
call near ptr ?processPed@CTaskSimpleWaitForMatchingLeaderAreaCodes@@QAE_NPAVCPed@@@Z
test al, al
je short loc_5f97ab
or dword ptr [esi + 01Ch], 1
jmp short loc_5f97ea
loc_5f97ab:
lea ecx, [esp + 018h]
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 018h], offset _ZTV15CTaskSimpleNone
push ebx
push -1
lea eax, [edi + 0Ch]
push eax
lea ecx, [esp + 02Ch]
push ecx
push esi
mov ecx, edi
mov byte ptr [esp + 078h], 1
call near ptr sub_5f7540
lea ecx, [esp + 018h]
mov byte ptr [esp + 064h], bl
mov dword ptr [esp + 018h], offset _ZTV15CTaskSimpleNone
call near ptr _ZN11CTaskSimpleD2Ev
loc_5f97ea:
lea ecx, [esp + 020h]
mov dword ptr [esp + 064h], 0FFFFFFFFh
mov dword ptr [esp + 020h], offset ??_7CTaskSimpleWaitForMatchingLeaderAreaCodes@@6B@
call near ptr ??1CTaskSimpleWaitUntilAreaCodesMatch@@UAE@XZ
mov ecx, dword ptr [esp + 014h]
loc_5f9807:
mov eax, dword ptr [esp + 0Ch]
mov edx, dword ptr [esp + 010h]
add eax, 4
dec edx
mov dword ptr [esp + 0Ch], eax
mov dword ptr [esp + 010h], edx
jne near ptr loc_5f9760
loc_5f9821:
mov ecx, dword ptr [esp + 05Ch]
pop edi
pop esi
xor eax, eax
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
