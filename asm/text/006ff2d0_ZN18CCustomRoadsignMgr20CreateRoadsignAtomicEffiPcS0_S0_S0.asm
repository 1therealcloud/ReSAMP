.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN18CCustomRoadsignMgr21CreateRoadsignAtomicAEffiPcS0_S0_S0_ih:near
public _ZN18CCustomRoadsignMgr20CreateRoadsignAtomicEffiPcS0_S0_S0_ih
public loc_6ff2fd
public loc_6ff309
public loc_6ff315
public loc_6ff321
.text segment byte public use32 'CODE'
_ZN18CCustomRoadsignMgr20CreateRoadsignAtomicEffiPcS0_S0_S0_ih:
sub esp, 010h
xor eax, eax
mov dword ptr [esp + 1], eax
mov dword ptr [esp + 5], eax
push esi
mov esi, dword ptr [esp + 024h]
test esi, esi
mov dword ptr [esp + 0Dh], eax
mov word ptr [esp + 011h], ax
push edi
mov byte ptr [esp + 8], 020h
mov byte ptr [esp + 017h], al
jne short loc_6ff2fd
lea esi, [esp + 8]
loc_6ff2fd:
mov edx, dword ptr [esp + 02Ch]
test edx, edx
jne short loc_6ff309
lea edx, [esp + 8]
loc_6ff309:
mov ecx, dword ptr [esp + 030h]
test ecx, ecx
jne short loc_6ff315
lea ecx, [esp + 8]
loc_6ff315:
mov eax, dword ptr [esp + 034h]
test eax, eax
jne short loc_6ff321
lea eax, [esp + 8]
loc_6ff321:
mov edi, dword ptr [esp + 03Ch]
push edi
mov edi, dword ptr [esp + 03Ch]
push edi
push eax
mov eax, dword ptr [esp + 028h]
push ecx
mov ecx, dword ptr [esp + 034h]
push edx
mov edx, dword ptr [esp + 034h]
push esi
push ecx
push edx
push eax
call near ptr _ZN18CCustomRoadsignMgr21CreateRoadsignAtomicAEffiPcS0_S0_S0_ih
add esp, 024h
pop edi
pop esi
add esp, 010h
ret
db 090h,090h,090h,090h
.text ends
end
