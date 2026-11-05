.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ??_7CTaskSimpleRunNamedAnim@@6B@:byte
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN12CAnimManager17GetAnimationBlockEPKc:near
extern _eh_handler_61a990:near
extern _getIfpAnimationByName:near
public CTaskSimpleRunNamedAnim__ctor
public loc_61aa35
public loc_61aa50
public loc_61aa77
public loc_61aa7a
.text segment byte public use32 'CODE'
CTaskSimpleRunNamedAnim__ctor:
push -1
push offset _eh_handler_61a990
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
push ecx
push ebx
push ebp
push esi
mov esi, ecx
mov dword ptr [esp + 0Ch], esi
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
mov ecx, dword ptr [esp + 028h]
mov dword ptr [esi + 038h], edx
mov dl, byte ptr [esp + 03Ch]
mov dword ptr [esi + 040h], eax
mov al, byte ptr [esp + 038h]
and dl, 1
mov dword ptr [esi], offset ??_7CTaskSimpleRunNamedAnim@@6B@
mov dword ptr [esi + 044h], ebx
mov dword ptr [esi + 048h], ebx
mov byte ptr [esi + 04Ch], bl
mov byte ptr [esi + 04Dh], bl
shl dl, 1
and al, 1
or dl, al
mov dword ptr [esi + 050h], ebx
mov dword ptr [esi + 054h], ebx
mov dword ptr [esi + 058h], ebx
mov al, byte ptr [esi + 0Ch]
mov dword ptr [esi + 05Ch], ecx
mov cl, byte ptr [esp + 034h]
shl dl, 3
and cl, 1
or dl, cl
shl dl, 1
and al, 08Dh
or dl, al
mov eax, dword ptr [esp + 020h]
mov byte ptr [esi + 0Ch], dl
lea ebp, [esi + 010h]
mov edx, ebp
mov dword ptr [esp + 018h], ebx
sub edx, eax
loc_61aa35:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_61aa35
mov eax, dword ptr [esp + 024h]
push edi
lea edi, [esi + 028h]
mov edx, edi
sub edx, eax
jmp short loc_61aa50
db 08Dh,049h,00h ; lea ecx, [ecx]
loc_61aa50:
mov cl, byte ptr [eax]
mov byte ptr [edx + eax*1], cl
inc eax
db 03Ah,0CBh ; cmp cl, bl
jne short loc_61aa50
push edi
call near ptr _ZN12CAnimManager17GetAnimationBlockEPKc
add esp, 4
cmp eax, ebx
pop edi
je short loc_61aa77
push eax
push ebp
call near ptr _getIfpAnimationByName
add esp, 8
mov dword ptr [esi + 03Ch], eax
jmp short loc_61aa7a
loc_61aa77:
mov dword ptr [esi + 03Ch], ebx
loc_61aa7a:
mov ecx, dword ptr [esp + 010h]
mov eax, esi
pop esi
pop ebp
pop ebx
mov dword ptr fs:[0], ecx
add esp, 010h
ret 024h
.text ends
end
