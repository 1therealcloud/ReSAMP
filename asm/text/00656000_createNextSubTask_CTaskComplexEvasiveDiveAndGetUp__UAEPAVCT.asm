.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern ?createEvasiveDiveSubTask@CTaskComplexEvasiveDiveAndGetUp@@QAEPAVCTask@@I@Z:near
extern _ZN8CGeneral16LimitRadianAngleEf:near
extern unk_86f418:byte
public ?createNextSubTask@CTaskComplexEvasiveDiveAndGetUp@@UAEPAVCTask@@PAVCPed@@@Z
public loc_656034
public loc_65606a
public loc_65607b
public loc_656093
.text segment byte public use32 'CODE'
?createNextSubTask@CTaskComplexEvasiveDiveAndGetUp@@UAEPAVCTask@@PAVCPed@@@Z:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 8]
mov eax, dword ptr [ecx]
push edi
xor edi, edi
call dword ptr [eax + 010h]
cmp eax, 01F7h
jg short loc_65607b
je short loc_65606a
sub eax, 0CAh
je short loc_656034
sub eax, 3
jne short loc_656093
push 0516h
mov ecx, esi
call near ptr ?createEvasiveDiveSubTask@CTaskComplexEvasiveDiveAndGetUp@@QAEPAVCTask@@I@Z
pop edi
pop esi
ret 4
loc_656034:
mov edi, dword ptr [esp + 0Ch]
mov ecx, dword ptr [edi + 0558h]
push ecx
call near ptr _ZN8CGeneral16LimitRadianAngleEf
fsub qword ptr ds:[unk_86f418]
add esp, 4
push 0CDh
fst dword ptr [edi + 0558h]
mov ecx, esi
fstp dword ptr [edi + 055Ch]
call near ptr ?createEvasiveDiveSubTask@CTaskComplexEvasiveDiveAndGetUp@@QAEPAVCTask@@I@Z
pop edi
pop esi
ret 4
loc_65606a:
push 0CAh
mov ecx, esi
call near ptr ?createEvasiveDiveSubTask@CTaskComplexEvasiveDiveAndGetUp@@QAEPAVCTask@@I@Z
pop edi
pop esi
ret 4
loc_65607b:
cmp eax, 0386h
jne short loc_656093
push 01F7h
mov ecx, esi
call near ptr ?createEvasiveDiveSubTask@CTaskComplexEvasiveDiveAndGetUp@@QAEPAVCTask@@I@Z
pop edi
pop esi
ret 4
loc_656093:
mov eax, edi
pop edi
pop esi
ret 4
db 090h,090h,090h,090h,090h,090h
.text ends
end
