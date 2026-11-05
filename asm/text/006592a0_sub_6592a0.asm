.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
public sub_6592a0
public loc_6592b6
public loc_6592c6
public loc_6592d2
public loc_6592d7
public loc_6592da
.text segment byte public use32 'CODE'
sub_6592a0:
mov edx, dword ptr [esp + 4]
mov eax, dword ptr [edx + 014h]
test eax, eax
push esi
push edi
lea edi, [eax + 030h]
jne short loc_6592d2
lea edi, [edx + 4]
lea esi, [edx + 4]
loc_6592b6:
mov eax, dword ptr [ecx + 0Ch]
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
lea edx, [ecx + 030h]
jne short loc_6592c6
lea edx, [eax + 4]
loc_6592c6:
mov ecx, dword ptr [eax + 014h]
test ecx, ecx
je short loc_6592d7
lea eax, [ecx + 030h]
jmp short loc_6592da
loc_6592d2:
lea esi, [eax + 030h]
jmp short loc_6592b6
loc_6592d7:
add eax, 4
loc_6592da:
mov ecx, dword ptr [edi + 4]
mov edx, dword ptr [edx + 4]
mov eax, dword ptr [eax]
push ecx
mov ecx, dword ptr [esi]
push ecx
push edx
push eax
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
fstp dword ptr [esp + 01Ch]
mov ecx, dword ptr [esp + 01Ch]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
add esp, 014h
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
