.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _CTask_86FD50__destructor:near
extern _ZN11CTaskSimpleC2Ev:near
extern _ZN11CTaskSimpleD2Ev:near
extern _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb:near
extern _ZTV15CTaskSimpleNone:byte
extern _eh_handler_5fab60:near
extern _sub_601CC0:near
extern _sub_699FA0:near
extern _sub_69A340:near
extern _sub_69A620:near
extern _sub_69A770:near
extern _sub_69B240:near
extern dummy_699DB0:near
extern sub_5f7540:near
public _sub_5FAB60
public loc_5fabc6
public loc_5fabd1
public loc_5fac00
public loc_5fac9e
public loc_5facb3
.text segment byte public use32 'CODE'
_sub_5FAB60:
push ebp
mov ebp, esp
and esp, 0FFFFFFF8h
push -1
push offset _eh_handler_5fab60
mov eax, dword ptr fs:[0]
push eax
mov dword ptr fs:[0], esp
sub esp, 0D0h
push ebx
push esi
push edi
lea edi, [ecx + 8]
lea esi, [ecx + 030h]
lea ecx, [esp + 028h]
call near ptr dummy_699DB0
push edi
lea ecx, [esp + 02Ch]
call near ptr _sub_69A340
mov edi, dword ptr [ebp + 8]
mov ecx, dword ptr [edi + 047Ch]
call near ptr _sub_601CC0
test eax, eax
je short loc_5fabc6
mov eax, dword ptr [edi + 058Ch]
test eax, eax
je short loc_5fabc6
push eax
lea eax, [esp + 02Ch]
push eax
call near ptr _sub_69A770
jmp short loc_5fabd1
loc_5fabc6:
lea ecx, [esp + 028h]
push edi
push ecx
call near ptr _sub_69A620
loc_5fabd1:
lea edx, [esp + 030h]
add esp, 8
push edx
call near ptr _sub_69B240
mov eax, dword ptr [esp + 02Ch]
add esp, 4
test eax, eax
mov dword ptr [esp + 010h], 0
jle near ptr loc_5facb3
mov ebx, offset _ZTV15CTaskSimpleNone
db 08Dh,09Bh,00h,00h,00h,00h ; lea ebx, [ebx]
loc_5fac00:
mov eax, dword ptr [esp + 010h]
mov edi, dword ptr [esp + eax*4 + 02Ch]
lea ecx, [esp + 01Ch]
push ecx
push edi
call near ptr _sub_699FA0
add esp, 8
test al, al
je near ptr loc_5fac9e
push 0
push 1
push 040000000h
lea edx, [esp + 028h]
push edx
push 7
lea ecx, [esp + 0BCh]
call near ptr _ZN20CTaskSimpleGoToPointC2EiRK7CVectorfbb
lea ecx, [esp + 014h]
mov dword ptr [esp + 0E4h], 0
call near ptr _ZN11CTaskSimpleC2Ev
mov dword ptr [esp + 014h], ebx
push 0
push -1
lea eax, [esi + 0Ch]
push eax
lea ecx, [esp + 0B4h]
push ecx
push edi
mov ecx, esi
mov byte ptr [esp + 0F8h], 1
call near ptr sub_5f7540
lea ecx, [esp + 014h]
mov byte ptr [esp + 0E4h], 0
mov dword ptr [esp + 014h], ebx
call near ptr _ZN11CTaskSimpleD2Ev
lea ecx, [esp + 0A8h]
mov dword ptr [esp + 0E4h], 0FFFFFFFFh
call near ptr _CTask_86FD50__destructor
loc_5fac9e:
mov eax, dword ptr [esp + 010h]
mov ecx, dword ptr [esp + 028h]
inc eax
cmp eax, ecx
mov dword ptr [esp + 010h], eax
jl near ptr loc_5fac00
loc_5facb3:
mov ecx, dword ptr [esp + 0DCh]
pop edi
pop esi
mov dword ptr fs:[0], ecx
pop ebx
mov esp, ebp
pop ebp
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
