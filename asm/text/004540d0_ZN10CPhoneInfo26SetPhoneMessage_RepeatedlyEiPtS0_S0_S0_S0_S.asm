.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN10CPhoneInfo26SetPhoneMessage_RepeatedlyEiPtS0_S0_S0_S0_S0_
public loc_454111
.text segment byte public use32 'CODE'
_ZN10CPhoneInfo26SetPhoneMessage_RepeatedlyEiPtS0_S0_S0_S0_S0_:
mov edx, dword ptr [esp + 8]
test edx, edx
je short loc_454111
mov eax, dword ptr [esp + 4]
imul eax, eax, 034h
add eax, ecx
mov ecx, dword ptr [esp + 0Ch]
mov dword ptr [eax + 014h], edx
mov edx, dword ptr [esp + 010h]
mov dword ptr [eax + 018h], ecx
mov ecx, dword ptr [esp + 014h]
mov dword ptr [eax + 01Ch], edx
mov edx, dword ptr [esp + 018h]
mov dword ptr [eax + 020h], ecx
mov ecx, dword ptr [esp + 01Ch]
mov dword ptr [eax + 024h], edx
mov dword ptr [eax + 028h], ecx
mov dword ptr [eax + 034h], 5
ret 01Ch
loc_454111:
mov edx, dword ptr [esp + 4]
inc edx
imul edx, edx, 034h
mov dword ptr [edx + ecx*1], 3
ret 01Ch
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
