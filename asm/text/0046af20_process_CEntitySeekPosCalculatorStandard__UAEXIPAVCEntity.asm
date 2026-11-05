.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public ?process@CEntitySeekPosCalculatorStandard@@UAEXIPAVCEntity@@PAURwV3D@@@Z
public loc_46af30
public loc_46af33
.text segment byte public use32 'CODE'
?process@CEntitySeekPosCalculatorStandard@@UAEXIPAVCEntity@@PAURwV3D@@@Z:
mov ecx, dword ptr [esp + 8]
mov eax, dword ptr [ecx + 014h]
test eax, eax
je short loc_46af30
add eax, 030h
jmp short loc_46af33
loc_46af30:
lea eax, [ecx + 4]
loc_46af33:
mov edx, dword ptr [eax]
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov dword ptr [ecx + 4], edx
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 8], eax
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
