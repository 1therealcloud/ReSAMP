.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Pi:byte
extern _Z15FindPlayerCoorsi:near
extern _ZN8CGeneral11GetATanOfXYEff:near
extern sub_429a70:near
public sub_42acb0
public loc_42accb
public loc_42ad25
.text segment byte public use32 'CODE'
sub_42acb0:
sub esp, 018h
push ebx
mov ebx, dword ptr [esp + 020h]
mov eax, dword ptr [ebx + 014h]
test eax, eax
push ebp
push esi
push edi
lea ebp, [eax + 030h]
jne short loc_42ad25
lea ebp, [ebx + 4]
lea edi, [ebx + 4]
loc_42accb:
lea eax, [esp + 010h]
push -1
push eax
call near ptr _Z15FindPlayerCoorsi
lea ecx, [esp + 024h]
push -1
push ecx
mov esi, eax
call near ptr _Z15FindPlayerCoorsi
fld dword ptr [eax + 4]
fsub dword ptr [ebp + 4]
add esp, 8
fstp dword ptr [esp + 4]
fld dword ptr [esi]
fsub dword ptr [edi]
fstp dword ptr [esp]
call near ptr _ZN8CGeneral11GetATanOfXYEff
fadd dword ptr ds:[_Pi]
push 0
push 0447A0000h
fstp dword ptr [esp + 03Ch]
mov edx, dword ptr [esp + 03Ch]
push edx
push ebx
call near ptr sub_429a70
add esp, 018h
pop edi
pop esi
pop ebp
pop ebx
add esp, 018h
ret
loc_42ad25:
lea edi, [eax + 030h]
jmp short loc_42accb
db 090h,090h,090h,090h,090h,090h
.text ends
end
