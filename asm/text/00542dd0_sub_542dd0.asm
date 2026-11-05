.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6CTimer12ms_fTimeStepE:byte
public sub_542dd0
public loc_542e13
.text segment byte public use32 'CODE'
sub_542dd0:
mov eax, dword ptr [ecx + 040h]
test ah, 020h
jne short loc_542e13
test al, 020h
jne short loc_542e13
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
mov eax, dword ptr [ecx + 014h]
fmul dword ptr [ecx + 044h]
fadd dword ptr [eax + 030h]
fstp dword ptr [eax + 030h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [ecx + 048h]
fadd dword ptr [eax + 034h]
fstp dword ptr [eax + 034h]
mov eax, dword ptr [ecx + 014h]
fld dword ptr ds:[_ZN6CTimer12ms_fTimeStepE]
fmul dword ptr [ecx + 04Ch]
fadd dword ptr [eax + 038h]
fstp dword ptr [eax + 038h]
ret
loc_542e13:
xor eax, eax
mov dword ptr [ecx + 04Ch], eax
mov dword ptr [ecx + 048h], eax
mov dword ptr [ecx + 044h], eax
ret
db 090h
.text ends
end
