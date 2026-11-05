.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii:near
extern _Znwj:near
extern _eh_handler_63acc0:near
extern sub_64e740:near
public sub_63acc0
public loc_63aced
public loc_63ad4e
public loc_63ad50
.text segment byte public use32 'CODE'
sub_63acc0:
mov eax, dword ptr fs:[0]
push -1
push offset _eh_handler_63acc0
push eax
mov dword ptr fs:[0], esp
sub esp, 018h
push esi
mov esi, ecx
mov ecx, dword ptr [esp + 02Ch]
mov eax, dword ptr [ecx + 014h]
test eax, eax
push edi
lea edi, [eax + 030h]
jne short loc_63aced
lea edi, [ecx + 4]
loc_63aced:
mov eax, dword ptr [esi + 014h]
mov ecx, dword ptr [esi + 0Ch]
push eax
push ecx
lea edx, [esp + 01Ch]
push edx
call near ptr sub_64e740
fld dword ptr [eax]
fsub dword ptr [edi]
push 01Ch
fstp dword ptr [esp + 018h]
fld dword ptr [eax + 4]
fsub dword ptr [edi + 4]
fstp dword ptr [esp + 01Ch]
fld dword ptr [eax + 8]
fsub dword ptr [edi + 8]
fstp dword ptr [esp + 020h]
call near ptr _Znwj
add esp, 010h
mov dword ptr [esp + 030h], eax
test eax, eax
mov dword ptr [esp + 028h], 0
je short loc_63ad4e
mov ecx, dword ptr [esi + 014h]
push ecx
push 0
push 0258h
lea edx, [esp + 014h]
push edx
mov ecx, eax
call near ptr _ZN28CTaskUtilityLineUpPedWithCarC2ERK7CVectoriii
jmp short loc_63ad50
loc_63ad4e:
xor eax, eax
loc_63ad50:
mov ecx, dword ptr [esp + 020h]
mov dword ptr [esi + 038h], eax
pop edi
pop esi
mov dword ptr fs:[0], ecx
add esp, 024h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
