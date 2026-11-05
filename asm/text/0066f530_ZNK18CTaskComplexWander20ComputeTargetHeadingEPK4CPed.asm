.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ThePaths:byte
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern sub_4509a0:near
public _ZNK18CTaskComplexWander20ComputeTargetHeadingEPK4CPed
public loc_66f572
public loc_66f575
.text segment byte public use32 'CODE'
_ZNK18CTaskComplexWander20ComputeTargetHeadingEPK4CPed:
sub esp, 018h
mov ecx, dword ptr [ecx + 01Ch]
push esi
mov esi, dword ptr [esp + 020h]
xor eax, eax
mov ax, word ptr [esi + 020h]
lea edx, [esp + 010h]
push eax
push ecx
push edx
mov ecx, offset ThePaths
call near ptr sub_4509a0
mov ecx, dword ptr [eax]
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [esp + 0Ch], eax
mov eax, dword ptr [esi + 014h]
test eax, eax
mov dword ptr [esp + 4], ecx
mov dword ptr [esp + 8], edx
je short loc_66f572
add eax, 030h
jmp short loc_66f575
loc_66f572:
lea eax, [esi + 4]
loc_66f575:
fld dword ptr [esp + 4]
push 0
fsub dword ptr [eax]
push 0
fstp dword ptr [esp + 018h]
mov edx, dword ptr [esp + 018h]
fld dword ptr [esp + 010h]
fsub dword ptr [eax + 4]
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
push ecx
push edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 030h]
mov eax, dword ptr [esp + 030h]
push eax
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 014h
pop esi
add esp, 018h
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
