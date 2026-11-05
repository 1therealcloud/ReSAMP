.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CPointRoutenwEj:near
extern _ZN12CTaskComplexC2Ev:near
extern __vt__CTaskComplexMoveFollowPointRoute:byte
extern _eh_handler_671510:near
extern sub_63a040:near
public CTaskComplexMoveFollowPointRoute__ctor
public loc_671592
public loc_6715a6
public loc_6715a8
public loc_6715ed
.text segment byte public use32 'CODE'
CTaskComplexMoveFollowPointRoute__ctor:
push -1
push offset _eh_handler_671510
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 8], esi
call near ptr _ZN12CTaskComplexC2Ev
mov eax, dword ptr [esp + 024h]
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [esi + 0Ch], eax
xor eax, eax
mov al, byte ptr [esp + 034h]
xor edx, edx
mov dl, byte ptr [esp + 038h]
mov dword ptr [esi + 014h], ecx
xor ecx, ecx
mov cl, byte ptr [esp + 030h]
xor edi, edi
and eax, 1
shl eax, 1
and edx, 1
or eax, edx
mov edx, dword ptr [esi + 028h]
shl eax, 2
and ecx, 1
or eax, ecx
and edx, 0FFFFFFF2h
or eax, edx
test al, 8
mov dword ptr [esp + 014h], edi
mov dword ptr [esi], offset __vt__CTaskComplexMoveFollowPointRoute
mov dword ptr [esi + 028h], eax
je short loc_671592
and eax, 0FFFFFF9Fh
mov dword ptr [esi + 028h], eax
mov dword ptr [esi + 02Ch], edi
mov dword ptr [esi + 030h], edi
mov dword ptr [esi + 034h], edi
mov dword ptr [esi + 038h], edi
loc_671592:
push 064h
call near ptr _ZN11CPointRoutenwEj
add esp, 4
cmp eax, edi
je short loc_6715a6
mov dword ptr [eax], edi
mov ecx, eax
jmp short loc_6715a8
loc_6715a6:
xor ecx, ecx
loc_6715a8:
mov eax, dword ptr [esp + 020h]
push eax
mov dword ptr [esi + 020h], ecx
call near ptr sub_63a040
mov edx, dword ptr [esp + 02Ch]
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 01Ch], edx
mov edx, dword ptr [esi + 028h]
or edx, 2
mov eax, edx
test al, 8
mov dword ptr [esi + 018h], ecx
mov dword ptr [esi + 024h], edi
mov dword ptr [esi + 010h], edi
mov dword ptr [esi + 028h], edx
je short loc_6715ed
and eax, 0FFFFFFDFh
or eax, 040h
mov dword ptr [esi + 02Ch], edi
mov dword ptr [esi + 030h], edi
mov dword ptr [esi + 034h], edi
mov dword ptr [esi + 038h], edi
mov dword ptr [esi + 028h], eax
loc_6715ed:
mov ecx, dword ptr [esp + 0Ch]
pop edi
mov eax, esi
pop esi
mov dword ptr fs:[0], ecx
add esp, 010h
ret 020h
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
