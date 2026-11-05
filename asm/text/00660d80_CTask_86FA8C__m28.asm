.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CStreaming12RequestModelEii:near
extern _ZN12CAnimManager15AddAnimBlockRefEi:near
extern _ZN12CAnimManager18RemoveAnimBlockRefEi:near
extern _ZN12CAnimManager22GetAnimationBlockIndexEPKc:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern aGangs:byte
extern sub_65e7f0:near
extern unk_b5d4b0:byte
public CTask_86FA8C__m28
public loc_660dc2
public loc_660dd1
public loc_660dee
public loc_660df1
public loc_660e0a
public loc_660e16
public loc_660e19
public loc_660e56
.text segment byte public use32 'CODE'
CTask_86FA8C__m28:
sub esp, 0Ch
push esi
mov esi, ecx
mov al, byte ptr [esi + 015h]
test al, al
jne short loc_660dd1
call near ptr sub_65e7f0
test al, al
je short loc_660df1
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
mov ecx, eax
shl ecx, 5
mov dl, byte ptr [ecx + unk_b5d4b0]
add esp, 4
cmp dl, 1
je short loc_660dc2
add eax, 063E7h
push 8
push eax
call near ptr _ZN10CStreaming12RequestModelEii
jmp short loc_660dee
loc_660dc2:
push eax
call near ptr _ZN12CAnimManager15AddAnimBlockRefEi
add esp, 4
mov byte ptr [esi + 015h], 1
jmp short loc_660df1
loc_660dd1:
call near ptr sub_65e7f0
test al, al
jne short loc_660df1
push offset aGangs
call near ptr _ZN12CAnimManager22GetAnimationBlockIndexEPKc
push eax
call near ptr _ZN12CAnimManager18RemoveAnimBlockRefEi
mov byte ptr [esi + 015h], 0
loc_660dee:
add esp, 8
loc_660df1:
mov edx, dword ptr [esi + 0Ch]
test edx, edx
je short loc_660e56
push edi
mov edi, dword ptr [esp + 018h]
mov eax, dword ptr [edi + 014h]
test eax, eax
lea ecx, [eax + 030h]
jne short loc_660e0a
lea ecx, [edi + 4]
loc_660e0a:
mov eax, dword ptr [edx + 014h]
test eax, eax
je short loc_660e16
add eax, 030h
jmp short loc_660e19
loc_660e16:
lea eax, [edx + 4]
loc_660e19:
fld dword ptr [eax]
push 0
fsub dword ptr [ecx]
push 0
fstp dword ptr [esp + 010h]
fld dword ptr [eax + 4]
mov eax, dword ptr [esp + 010h]
fsub dword ptr [ecx + 4]
fstp dword ptr [esp + 014h]
mov edx, dword ptr [esp + 014h]
push edx
push eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 028h]
mov ecx, dword ptr [esp + 028h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 014h
fstp dword ptr [edi + 055Ch]
pop edi
loc_660e56:
mov eax, dword ptr [esi + 8]
pop esi
add esp, 0Ch
ret 4
.text ends
end
