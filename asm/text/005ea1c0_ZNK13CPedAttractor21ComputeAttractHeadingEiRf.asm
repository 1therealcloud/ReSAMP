.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CGeneral27GetRadianAngleBetweenPointsEffff:near
extern sub_5e9640:near
public _ZNK13CPedAttractor21ComputeAttractHeadingEiRf
public loc_5ea1dd
public loc_5ea20e
public loc_5ea210
.text segment byte public use32 'CODE'
_ZNK13CPedAttractor21ComputeAttractHeadingEiRf:
sub esp, 0Ch
push edi
mov edi, ecx
mov eax, dword ptr [edi + 4]
test eax, eax
je short loc_5ea210
push ebx
mov ebx, dword ptr [esp + 018h]
test ebx, ebx
push esi
lea eax, [edi + 074h]
je short loc_5ea1dd
lea eax, [edi + 068h]
loc_5ea1dd:
mov edx, eax
mov eax, dword ptr [edx]
mov ecx, dword ptr [edx + 4]
mov edx, dword ptr [edx + 8]
push 0
push 0
push ecx
push eax
mov dword ptr [esp + 024h], edx
call near ptr _ZN8CGeneral27GetRadianAngleBetweenPointsEffff
mov esi, dword ptr [esp + 030h]
add esp, 010h
fstp dword ptr [esi]
test ebx, ebx
je short loc_5ea20e
mov ecx, edi
call near ptr sub_5e9640
fadd dword ptr [esi]
fstp dword ptr [esi]
loc_5ea20e:
pop esi
pop ebx
loc_5ea210:
pop edi
add esp, 0Ch
ret 8
db 090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
