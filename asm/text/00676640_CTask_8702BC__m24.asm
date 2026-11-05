.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern CPathNode__GetCoors:near
extern CTask_8700A8__constructor:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZN5CTasknwEj:near
extern _ZN7CMatrix14SetRotateZOnlyEf:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern _eh_handler_676640:near
extern g_interiorMan:byte
extern sub_598620:near
extern unk_86fca4:byte
extern unk_86fca8:byte
extern unk_96f854:byte
public CTask_8702BC__m24
public loc_676674
public loc_6766cc
public loc_6766e1
public loc_676735
public loc_67673c
public loc_676751
public loc_6767c8
public loc_676833
public loc_676835
.text segment byte public use32 'CODE'
CTask_8702BC__m24:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_676640
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push esi
mov esi, ecx
mov eax, dword ptr [esi + 0Ch]
test eax, eax
jne short loc_676674
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_676674:
mov cl, byte ptr [esi + 014h]
test cl, cl
push edi
je near ptr loc_676751
mov esi, dword ptr [eax + 018h]
mov ecx, dword ptr [eax + 010h]
mov edx, dword ptr [eax + 014h]
add eax, 4
mov dword ptr [esp + 01Ch], esi
mov esi, dword ptr [eax]
mov dword ptr [esp + 8], esi
mov esi, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], esi
mov esi, dword ptr [esp + 030h]
mov dword ptr [esp + 010h], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
je short loc_6766cc
mov edi, dword ptr [esp + 8]
mov dword ptr [eax + 030h], edi
mov eax, dword ptr [esi + 014h]
mov edi, dword ptr [esp + 0Ch]
mov dword ptr [eax + 034h], edi
mov eax, dword ptr [esi + 014h]
mov edi, dword ptr [esp + 010h]
mov dword ptr [eax + 038h], edi
jmp short loc_6766e1
loc_6766cc:
mov eax, dword ptr [esp + 8]
mov dword ptr [esi + 4], eax
mov eax, dword ptr [esp + 0Ch]
mov dword ptr [esi + 8], eax
mov eax, dword ptr [esp + 010h]
mov dword ptr [esi + 0Ch], eax
loc_6766e1:
push 0
push 0
push edx
push ecx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 040h]
mov ecx, dword ptr [esp + 040h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fstp dword ptr [esp + 044h]
mov edx, dword ptr [esp + 044h]
mov ecx, dword ptr [esi + 014h]
add esp, 014h
test ecx, ecx
mov eax, edx
mov dword ptr [esi + 055Ch], edx
mov dword ptr [esi + 0558h], eax
je short loc_676735
push edx
call near ptr _ZN7CMatrix14SetRotateZOnlyEf
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_676735:
mov eax, dword ptr [esp + 030h]
mov dword ptr [esi + 010h], eax
loc_67673c:
pop edi
xor eax, eax
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_676751:
mov ecx, dword ptr [esp + 030h]
push ecx
mov ecx, offset g_interiorMan
call near ptr sub_598620
mov edi, eax
mov eax, dword ptr [esi + 010h]
cmp edi, eax
jne short loc_6767c8
push 030h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 0
je short loc_67673c
mov edx, dword ptr [esi + 0Ch]
mov ecx, dword ptr [edx + 4]
add edx, 4
mov dword ptr [esp + 8], ecx
mov ecx, dword ptr [edx + 4]
push 0
push 0
mov dword ptr [esp + 014h], ecx
mov edx, dword ptr [edx + 8]
push 03E4CCCCDh
lea ecx, [esp + 014h]
push ecx
push 4
mov ecx, eax
mov dword ptr [esp + 024h], edx
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
pop edi
pop esi
mov ecx, dword ptr [esp + 018h]
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
loc_6767c8:
mov eax, dword ptr [eax + 03F0h]
mov dword ptr [esp + 030h], eax
mov ecx, dword ptr [esp + 030h]
shr ecx, 010h
imul ecx, ecx, 01Ch
movzx eax, ax
lea edx, [esp + 014h]
push edx
add ecx, dword ptr [eax*4 + unk_96f854]
call near ptr CPathNode__GetCoors
push 060h
call near ptr _ZN5CTasknwEj
add esp, 4
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 1
je short loc_676833
mov ecx, dword ptr ds:[unk_86fca8]
mov edx, dword ptr ds:[unk_86fca4]
push 1
push -1
push 0
push ecx
push edx
push 03E4CCCCDh
lea ecx, [esp + 02Ch]
push ecx
push 4
mov ecx, eax
call near ptr CTask_8700A8__constructor
jmp short loc_676835
loc_676833:
xor eax, eax
loc_676835:
mov edx, dword ptr [edi + 03F0h]
mov ecx, dword ptr [esp + 020h]
pop edi
mov dword ptr [eax + 028h], edx
pop esi
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
