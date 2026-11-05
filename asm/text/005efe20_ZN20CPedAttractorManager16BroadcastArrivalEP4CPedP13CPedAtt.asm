.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern sub_5ebcb0:near
extern sub_5ef920:near
public _ZN20CPedAttractorManager16BroadcastArrivalEP4CPedP13CPedAttractor
public loc_5efe33
public loc_5efe5e
public loc_5efe6e
public loc_5efe81
public loc_5efe94
public loc_5efea7
public loc_5efeba
public loc_5efecd
public loc_5efee0
public loc_5efef3
public loc_5eff09
public loc_5eff1f
public loc_5eff28
.text segment byte public use32 'CODE'
_ZN20CPedAttractorManager16BroadcastArrivalEP4CPedP13CPedAttractor:
push esi
push edi
mov edi, dword ptr [esp + 010h]
test edi, edi
mov esi, ecx
jne short loc_5efe33
pop edi
xor al, al
pop esi
ret 8
loc_5efe33:
push ebx
mov ebx, dword ptr [esp + 010h]
push ebx
mov ecx, esi
call near ptr sub_5ebcb0
test al, al
db 0Fh,084h,0D7h,00h,00h,00h ; je 0x5eff1f
mov eax, dword ptr [edi]
mov ecx, edi
call dword ptr [eax]
cmp eax, 9
db 0Fh,087h,0C8h,00h,00h,00h ; ja 0x5eff1f
db 0FFh,024h,085h ; jmp dword ptr [eax*4 + 0x5eff28]
dd offset loc_5eff28
loc_5efe5e:
push esi
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5efe6e:
lea ecx, [esi + 010h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5efe81:
lea edx, [esi + 020h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5efe94:
lea eax, [esi + 030h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5efea7:
lea ecx, [esi + 040h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5efeba:
lea edx, [esi + 050h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5efecd:
lea eax, [esi + 060h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5efee0:
lea ecx, [esi + 070h]
push ecx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5efef3:
lea edx, [esi + 080h]
push edx
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5eff09:
lea eax, [esi + 090h]
push eax
push edi
push ebx
mov ecx, esi
call near ptr sub_5ef920
pop ebx
pop edi
pop esi
ret 8
loc_5eff1f:
pop ebx
pop edi
xor al, al
pop esi
ret 8
nop
loc_5eff28:
dd offset loc_5efe6e
dd offset loc_5efe5e
dd offset loc_5efe81
dd offset loc_5efe94
dd offset loc_5efea7
dd offset loc_5efeba
dd offset loc_5efecd
dd offset loc_5efee0
dd offset loc_5efef3
dd offset loc_5eff09
.text ends
end
