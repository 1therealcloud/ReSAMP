.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE:near
extern sub_4af460:near
extern sub_5ebd70:near
extern sub_6f9f60:near
public _ZN20CPedAttractorManager24RegisterPedWithAttractorEP4CPedP9C2dEffectP7CEntityi
public loc_5efcd0
public loc_5efd05
public loc_5efd1c
public loc_5efd1f
public loc_5efd36
public loc_5efd50
public loc_5efd6a
public loc_5efd6f
public loc_5efd89
public loc_5efda3
public loc_5efdab
public loc_5efdc8
public loc_5efde5
public loc_5efdf0
.text segment byte public use32 'CODE'
_ZN20CPedAttractorManager24RegisterPedWithAttractorEP4CPedP9C2dEffectP7CEntityi:
push ebx
push esi
push edi
mov edi, dword ptr [esp + 014h]
push edi
mov esi, ecx
call near ptr sub_6f9f60
mov ebx, dword ptr [esp + 01Ch]
add esp, 4
test eax, eax
jge short loc_5efcd0
push edi
push ebx
call near ptr sub_4af460
add esp, 8
test al, al
jne short loc_5efcd0
pop edi
pop esi
xor eax, eax
pop ebx
ret 010h
loc_5efcd0:
push ebp
mov ebp, dword ptr [esp + 014h]
push ebx
push edi
push ebp
mov ecx, esi
call near ptr sub_5ebd70
test al, al
db 0Fh,085h,0FEh,00h,00h,00h ; jne 0x5efde5
cmp byte ptr [edi + 0Ch], 3
db 0Fh,085h,0F4h,00h,00h,00h ; jne 0x5efde5
movzx eax, byte ptr [edi + 034h]
cmp eax, 9
db 0Fh,087h,0E7h,00h,00h,00h ; ja 0x5efde5
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5efdf0]
dd offset loc_5efdf0
loc_5efd05:
mov eax, dword ptr [esp + 020h]
push esi
push eax
push ebx
push edi
push ebp
mov ecx, esi
call near ptr _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
pop ebp
pop edi
pop esi
pop ebx
ret 010h
loc_5efd1c:
lea ecx, [esi + 010h]
loc_5efd1f:
mov edx, dword ptr [esp + 020h]
push ecx
push edx
push ebx
push edi
push ebp
mov ecx, esi
call near ptr _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
pop ebp
pop edi
pop esi
pop ebx
ret 010h
loc_5efd36:
mov ecx, dword ptr [esp + 020h]
lea eax, [esi + 020h]
push eax
push ecx
push ebx
push edi
push ebp
mov ecx, esi
call near ptr _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
pop ebp
pop edi
pop esi
pop ebx
ret 010h
loc_5efd50:
mov eax, dword ptr [esp + 020h]
lea edx, [esi + 030h]
push edx
push eax
push ebx
push edi
push ebp
mov ecx, esi
call near ptr _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
pop ebp
pop edi
pop esi
pop ebx
ret 010h
loc_5efd6a:
lea ecx, [esi + 040h]
jmp short loc_5efd1f
loc_5efd6f:
mov ecx, dword ptr [esp + 020h]
lea eax, [esi + 050h]
push eax
push ecx
push ebx
push edi
push ebp
mov ecx, esi
call near ptr _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
pop ebp
pop edi
pop esi
pop ebx
ret 010h
loc_5efd89:
mov eax, dword ptr [esp + 020h]
lea edx, [esi + 060h]
push edx
push eax
push ebx
push edi
push ebp
mov ecx, esi
call near ptr _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
pop ebp
pop edi
pop esi
pop ebx
ret 010h
loc_5efda3:
lea ecx, [esi + 070h]
jmp near ptr loc_5efd1f
loc_5efdab:
mov ecx, dword ptr [esp + 020h]
lea eax, [esi + 080h]
push eax
push ecx
push ebx
push edi
push ebp
mov ecx, esi
call near ptr _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
pop ebp
pop edi
pop esi
pop ebx
ret 010h
loc_5efdc8:
mov eax, dword ptr [esp + 020h]
lea edx, [esi + 090h]
push edx
push eax
push ebx
push edi
push ebp
mov ecx, esi
call near ptr _ZN20CPedAttractorManager11RegisterPedEP4CPedP9C2dEffectP7CEntityiR6SArrayIP13CPedAttractorE
pop ebp
pop edi
pop esi
pop ebx
ret 010h
loc_5efde5:
pop ebp
pop edi
pop esi
xor eax, eax
pop ebx
ret 010h
mov edi, edi
loc_5efdf0:
dd offset loc_5efd1c
dd offset loc_5efd05
dd offset loc_5efd36
dd offset loc_5efd50
dd offset loc_5efd6a
dd offset loc_5efd6f
dd offset loc_5efd89
dd offset loc_5efda3
dd offset loc_5efdab
dd offset loc_5efdc8
nop
nop
nop
nop
nop
nop
nop
nop
.text ends
end
