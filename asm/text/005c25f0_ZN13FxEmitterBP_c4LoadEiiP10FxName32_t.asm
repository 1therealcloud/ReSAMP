.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _Z8ReadLineiPci:near
extern _ZN10FxPrimBP_c4LoadEiiP10FxName32_t:near
extern __ftol2:near
extern aSF:byte
extern sscanf:near
extern unk_859a44:byte
public _ZN13FxEmitterBP_c4LoadEiiP10FxName32_t
.text segment byte public use32 'CODE'
_ZN13FxEmitterBP_c4LoadEiiP10FxName32_t:
mov eax, dword ptr [esp + 0Ch]
sub esp, 0184h
push esi
push edi
mov edi, dword ptr [esp + 0190h]
mov esi, ecx
mov ecx, dword ptr [esp + 0194h]
push eax
push ecx
push edi
mov ecx, esi
call near ptr _ZN10FxPrimBP_c4LoadEiiP10FxName32_t
push 0100h
lea edx, [esp + 090h]
push edx
push edi
call near ptr _Z8ReadLineiPci
lea eax, [esp + 014h]
push eax
lea ecx, [esp + 01Ch]
push ecx
lea edx, [esp + 0A0h]
push offset aSF
push edx
call near ptr sscanf
fld dword ptr [esp + 024h]
fmul dword ptr ds:[unk_859a44]
call near ptr __ftol2
mov word ptr [esi + 038h], ax
push 0100h
lea eax, [esp + 0ACh]
push eax
push edi
call near ptr _Z8ReadLineiPci
lea ecx, [esp + 030h]
push ecx
lea edx, [esp + 038h]
push edx
lea eax, [esp + 0BCh]
push offset aSF
push eax
call near ptr sscanf
fld dword ptr [esp + 040h]
fmul dword ptr ds:[unk_859a44]
add esp, 038h
call near ptr __ftol2
mov word ptr [esi + 03Ah], ax
pop edi
mov al, 1
pop esi
add esp, 0184h
ret 0Ch
db 090h,090h,090h,090h,090h,090h
.text ends
end
