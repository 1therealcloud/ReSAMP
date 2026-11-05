.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN19CDecisionMakerTypes16AddDecisionMakerERK14CDecisionMakerhhi:near
public _ZN19CDecisionMakerTypes17CopyDecisionMakerEiih
public loc_607114
public loc_607127
.text segment byte public use32 'CODE'
_ZN19CDecisionMakerTypes17CopyDecisionMakerEiih:
mov eax, dword ptr [esp + 4]
cmp eax, -1
jne short loc_607127
mov eax, dword ptr [esp + 8]
test eax, eax
jne short loc_607114
mov dword ptr [esp + 8], eax
lea edx, [ecx + 0CB50h]
mov dword ptr [esp + 4], edx
jmp near ptr _ZN19CDecisionMakerTypes16AddDecisionMakerERK14CDecisionMakerhhi
loc_607114:
mov dword ptr [esp + 8], eax
lea eax, [ecx + 0E824h]
mov dword ptr [esp + 4], eax
jmp near ptr _ZN19CDecisionMakerTypes16AddDecisionMakerERK14CDecisionMakerhhi
loc_607127:
imul eax, eax, 099Ch
lea eax, [eax + ecx*1 + 4]
mov dword ptr [esp + 4], eax
jmp near ptr _ZN19CDecisionMakerTypes16AddDecisionMakerERK14CDecisionMakerhhi
db 090h,090h,090h,090h,090h,090h
.text ends
end
