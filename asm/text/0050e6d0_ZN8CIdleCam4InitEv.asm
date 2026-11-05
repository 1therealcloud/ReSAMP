.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN8CIdleCam5ResetEb:near
public _ZN8CIdleCam4InitEv
.text segment byte public use32 'CODE'
_ZN8CIdleCam4InitEv:
mov eax, 041700000h
mov dword ptr [ecx + 048h], eax
mov dword ptr [ecx + 068h], eax
xor eax, eax
mov edx, 0453B8000h
push eax
mov dword ptr [ecx + 014h], 044FA0000h
mov dword ptr [ecx + 028h], 047AFC800h
mov dword ptr [ecx + 040h], edx
mov dword ptr [ecx + 044h], 040800000h
mov dword ptr [ecx + 04Ch], 042A00000h
mov dword ptr [ecx + 088h], 03F800000h
mov dword ptr [ecx + 08Ch], edx
mov dword ptr [ecx + 06Ch], 0428C0000h
mov dword ptr [ecx + 074h], 0447A0000h
mov dword ptr [ecx + 050h], 0Eh
mov dword ptr [ecx + 07Ch], 0463B8000h
mov dword ptr [ecx + 038h], 0459C4000h
mov dword ptr [ecx + 084h], 040000000h
mov dword ptr [ecx + 090h], eax
mov dword ptr [ecx + 094h], eax
call near ptr _ZN8CIdleCam5ResetEb
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
