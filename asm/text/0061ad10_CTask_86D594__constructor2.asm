.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern __vt__CTask_86D594:byte
extern _eh_handler_61ad10:near
extern _getIfpAnimationByName:near
public CTask_86D594__constructor2
public loc_61ad98
public loc_61adb0
.text segment byte public use32 'CODE'
CTask_86D594__constructor2:
push -1
push offset _eh_handler_61ad10
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, ecx
push edi
mov dword ptr [esp + 010h], esi
call near ptr _ZN11CTaskSimpleC2Ev
mov al, byte ptr [esp + 040h]
mov cl, byte ptr [esi + 0Ch]
and al, 1
shl al, 2
and cl, 0F8h
xor ebx, ebx
or al, cl
mov dword ptr [esi + 8], ebx
mov byte ptr [esi + 0Ch], al
mov edx, dword ptr [esp + 02Ch]
mov eax, dword ptr [esp + 030h]
mov ecx, dword ptr [esp + 034h]
mov dword ptr [esi + 018h], edx
mov edx, dword ptr [esp + 038h]
mov dword ptr [esi + 048h], eax
mov eax, dword ptr [esp + 03Ch]
mov dword ptr [esi], offset __vt__CTask_86D594
mov dword ptr [esi + 060h], ebx
mov dword ptr [esi + 064h], ebx
mov byte ptr [esi + 068h], bl
mov byte ptr [esi + 069h], bl
mov dword ptr [esi + 050h], edx
lea ebp, [esi + 01Ch]
mov dword ptr [esi + 05Ch], eax
mov eax, dword ptr [esp + 024h]
mov edx, ebp
mov dword ptr [esp + 01Ch], ebx
mov word ptr [esi + 06Ch], 01A8h
mov dword ptr [esi + 04Ch], ecx
sub edx, eax
loc_61ad98:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_61ad98
mov eax, dword ptr [esp + 028h]
lea edi, [esi + 034h]
mov edx, edi
sub edx, eax
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_61adb0:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_61adb0
push edi
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
push eax
push ebp
call near ptr _getIfpAnimationByName
mov ecx, dword ptr [esp + 020h]
add esp, 0Ch
mov dword ptr [esi + 044h], eax
pop edi
mov dword ptr [esi + 010h], ebx
mov dword ptr [esi + 014h], 0BFh
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 020h
db 090h,090h
.text ends
end
