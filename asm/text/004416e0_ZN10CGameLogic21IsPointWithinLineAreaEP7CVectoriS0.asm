.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CCollision23Test2DLineAgainst2DLineEffffffff:near
public _ZN10CGameLogic21IsPointWithinLineAreaEP7CVectoriS0_
public loc_441704
public loc_44174d
public loc_44175f
.text segment byte public use32 'CODE'
_ZN10CGameLogic21IsPointWithinLineAreaEP7CVectoriS0_:
push ecx
push ebx
mov ebx, dword ptr [esp + 010h]
test ebx, ebx
mov dword ptr [esp + 4], 0
jle short loc_44175f
push ebp
mov ebp, dword ptr [esp + 010h]
push esi
push edi
mov edi, 1
mov esi, ebp
mov dword ptr [esp + 01Ch], ebx
loc_441704:
mov eax, edi
cdq
idiv ebx
mov ecx, dword ptr [esi + 4]
sub esp, 8
lea eax, [edx + edx*2]
fld dword ptr [ebp + eax*4 + 4]
mov edx, dword ptr [esi]
fsub dword ptr [esi + 4]
lea eax, [ebp + eax*4]
fstp dword ptr [esp + 4]
fld dword ptr [eax]
mov eax, dword ptr [esp + 02Ch]
fsub dword ptr [esi]
fstp dword ptr [esp]
push ecx
mov ecx, dword ptr [esp + 02Ch]
push edx
push 0
push 049742400h
push eax
push ecx
call near ptr _ZN10CCollision23Test2DLineAgainst2DLineEffffffff
add esp, 020h
test al, al
je short loc_44174d
inc dword ptr [esp + 010h]
loc_44174d:
mov eax, dword ptr [esp + 01Ch]
inc edi
add esi, 0Ch
dec eax
mov dword ptr [esp + 01Ch], eax
jne short loc_441704
pop edi
pop esi
pop ebp
loc_44175f:
mov eax, dword ptr [esp + 4]
and eax, 1
pop ebx
pop ecx
ret
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
