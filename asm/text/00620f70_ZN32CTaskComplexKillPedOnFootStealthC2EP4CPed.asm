.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji:near
extern _ZTV32CTaskComplexKillPedOnFootStealth:byte
public _ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed
public loc_620fba
public loc_620fbd
public loc_620fce
.text segment byte public use32 'CODE'
_ZN32CTaskComplexKillPedOnFootStealthC2EP4CPed:
push esi
push edi
mov edi, dword ptr [esp + 0Ch]
push 1
push 0
push 0
push 0
push -1
push edi
mov esi, ecx
call near ptr _ZN25CTaskComplexKillPedOnFootC2EP4CPedijjji
test edi, edi
mov dword ptr [esi], offset _ZTV32CTaskComplexKillPedOnFootStealth
mov dword ptr [esi + 038h], 0
mov dword ptr [esi + 03Ch], 0
mov dword ptr [esi + 040h], 0C61C3F9Ah
mov dword ptr [esi + 044h], 0FFFFFFFFh
je short loc_620fce
mov eax, dword ptr [edi + 014h]
test eax, eax
je short loc_620fba
add eax, 030h
jmp short loc_620fbd
loc_620fba:
lea eax, [edi + 4]
loc_620fbd:
mov ecx, dword ptr [eax]
mov dword ptr [esi + 038h], ecx
mov edx, dword ptr [eax + 4]
mov dword ptr [esi + 03Ch], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [esi + 040h], eax
loc_620fce:
pop edi
mov eax, esi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
