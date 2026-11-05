.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN20CScriptedEffectPairs5FlushEv
.text segment byte public use32 'CODE'
_ZN20CScriptedEffectPairs5FlushEv:
or eax, 0FFFFFFFFh
xor edx, edx
mov dword ptr [ecx + 4], eax
mov dword ptr [ecx + 8], eax
mov dword ptr [ecx + 010h], eax
mov dword ptr [ecx + 014h], eax
mov dword ptr [ecx + 0Ch], eax
mov dword ptr [ecx + 018h], eax
mov dword ptr [ecx + 020h], eax
mov byte ptr [ecx + 024h], dl
mov dword ptr [ecx + 028h], eax
mov dword ptr [ecx + 02Ch], eax
mov dword ptr [ecx + 034h], eax
mov dword ptr [ecx + 038h], eax
mov dword ptr [ecx + 030h], eax
mov dword ptr [ecx + 03Ch], eax
mov dword ptr [ecx + 044h], eax
mov byte ptr [ecx + 048h], dl
mov dword ptr [ecx + 04Ch], eax
mov dword ptr [ecx + 050h], eax
mov dword ptr [ecx + 058h], eax
mov dword ptr [ecx + 05Ch], eax
mov dword ptr [ecx + 054h], eax
mov dword ptr [ecx + 060h], eax
mov dword ptr [ecx + 068h], eax
mov byte ptr [ecx + 06Ch], dl
mov dword ptr [ecx + 070h], eax
mov dword ptr [ecx + 074h], eax
mov dword ptr [ecx + 07Ch], eax
mov dword ptr [ecx + 080h], eax
mov dword ptr [ecx + 078h], eax
mov dword ptr [ecx + 084h], eax
mov dword ptr [ecx + 08Ch], eax
mov byte ptr [ecx + 090h], dl
mov dword ptr [ecx], edx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
