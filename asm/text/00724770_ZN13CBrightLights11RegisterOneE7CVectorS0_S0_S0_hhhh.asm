.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern _ZN13CBrightLights13aBrightLightsE:byte
extern _ZN13CBrightLights15NumBrightLightsE:byte
extern unk_858b34:byte
extern unk_b6f02c:byte
extern unk_b6f03c:byte
extern unk_b6f118:byte
extern unk_c7cb64:byte
extern unk_c7cb70:byte
extern unk_c7cb7c:byte
extern unk_c7cb88:byte
extern unk_c7cb8c:byte
extern unk_c7cb8d:byte
extern unk_c7cb8e:byte
extern unk_c7cb8f:byte
public _ZN13CBrightLights11RegisterOneE7CVectorS0_S0_S0_hhhh
public loc_72479a
public loc_72479f
public loc_724882
.text segment byte public use32 'CODE'
_ZN13CBrightLights11RegisterOneE7CVectorS0_S0_S0_hhhh:
push ebx
mov bl, byte ptr [esp + 038h]
test bl, bl
je near ptr loc_724882
mov edx, dword ptr ds:[_ZN13CBrightLights15NumBrightLightsE]
cmp edx, 020h
jge near ptr loc_724882
mov eax, dword ptr ds:[unk_b6f03c]
test eax, eax
je short loc_72479a
add eax, 030h
jmp short loc_72479f
loc_72479a:
mov eax, offset unk_b6f02c
loc_72479f:
fld dword ptr [esp + 8]
mov ecx, edx
fsub dword ptr [eax]
imul ecx, ecx, 038h
fld dword ptr [esp + 0Ch]
fsub dword ptr [eax + 4]
fld dword ptr [esp + 010h]
fsub dword ptr [eax + 8]
fld st(0)
fmul st(0), st(1)
fld st(2)
fmul st(0), st(3)
faddp st(1), st(0)
fld st(3)
fmul st(0), st(4)
faddp st(1), st(0)
fsqrt
fstp st(3)
fstp st(0)
fstp st(0)
fdiv dword ptr ds:[unk_b6f118]
fst dword ptr [ecx + unk_c7cb88]
fcomp dword ptr ds:[unk_858b34]
fnstsw ax
test ah, 041h
jp near ptr loc_724882
push esi
mov esi, dword ptr [esp + 0Ch]
lea eax, [ecx + _ZN13CBrightLights13aBrightLightsE]
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 010h]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 014h]
mov dword ptr [eax + 8], esi
mov esi, dword ptr [esp + 018h]
lea eax, [ecx + unk_c7cb64]
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 01Ch]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 020h]
mov dword ptr [eax + 8], esi
mov esi, dword ptr [esp + 024h]
lea eax, [ecx + unk_c7cb70]
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 028h]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 02Ch]
mov dword ptr [eax + 8], esi
mov esi, dword ptr [esp + 030h]
lea eax, [ecx + unk_c7cb7c]
mov dword ptr [eax], esi
mov esi, dword ptr [esp + 034h]
mov dword ptr [eax + 4], esi
mov esi, dword ptr [esp + 038h]
mov dword ptr [eax + 8], esi
mov al, byte ptr [esp + 040h]
mov byte ptr [ecx + unk_c7cb8c], bl
mov byte ptr [ecx + unk_c7cb8d], al
mov al, byte ptr [esp + 044h]
mov byte ptr [ecx + unk_c7cb8e], al
mov al, byte ptr [esp + 048h]
inc edx
mov byte ptr [ecx + unk_c7cb8f], al
mov dword ptr ds:[_ZN13CBrightLights15NumBrightLightsE], edx
pop esi
loc_724882:
pop ebx
ret
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
