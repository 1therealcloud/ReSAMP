.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN10CTimeCycle16m_CurrentColoursE:byte
extern _ZN10CTimeCycle19CalcColoursForPointE7CVectorP10CColourSet:near
extern unk_b6f02c:byte
extern unk_b6f03c:byte
public _ZN10CTimeCycle6UpdateEv
public loc_56176e
public loc_561773
.text segment byte public use32 'CODE'
_ZN10CTimeCycle6UpdateEv:
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_56176e
add eax, 030h
jmp short loc_561773
loc_56176e:
mov eax, offset unk_b6f02c
loc_561773:
mov edx, dword ptr [eax]
push offset _ZN10CTimeCycle16m_CurrentColoursE
sub esp, 0Ch
mov ecx, esp
mov dword ptr [ecx], edx
mov edx, dword ptr [eax + 4]
mov eax, dword ptr [eax + 8]
mov dword ptr [ecx + 4], edx
mov dword ptr [ecx + 8], eax
call near ptr _ZN10CTimeCycle19CalcColoursForPointE7CVectorP10CColourSet
add esp, 010h
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
