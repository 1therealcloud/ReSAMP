.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN6List_cC2Ev:near
extern _ZTV10FxPrimBP_c:byte
public _ZN10FxPrimBP_cC2Ev
.text segment byte public use32 'CODE'
_ZN10FxPrimBP_cC2Ev:
push esi
mov esi, ecx
lea ecx, [esi + 020h]
mov dword ptr [esi], offset _ZTV10FxPrimBP_c
call near ptr _ZN6List_cC2Ev
xor eax, eax
mov dword ptr [esi + 0Ch], eax
mov dword ptr [esi + 010h], eax
mov dword ptr [esi + 014h], eax
mov dword ptr [esi + 018h], eax
mov eax, esi
pop esi
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
