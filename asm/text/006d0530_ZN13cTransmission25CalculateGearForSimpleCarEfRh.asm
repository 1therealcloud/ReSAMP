.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
public _ZN13cTransmission25CalculateGearForSimpleCarEfRh
public loc_6d0568
public loc_6d0583
public loc_6d0585
.text segment byte public use32 'CODE'
_ZN13cTransmission25CalculateGearForSimpleCarEfRh:
mov eax, dword ptr [esp + 4]
fld dword ptr [esp + 4]
push esi
mov dword ptr [ecx + 064h], eax
push edi
mov edi, dword ptr [esp + 010h]
movzx edx, byte ptr [edi]
lea eax, [edx + edx*2]
lea esi, [ecx + eax*4]
fcomp dword ptr [esi + 4]
fnstsw ax
test ah, 041h
jne short loc_6d0568
movzx ecx, byte ptr [ecx + 04Ah]
lea eax, [edx + 1]
cmp ecx, eax
jge short loc_6d0583
mov eax, ecx
mov byte ptr [edi], al
pop edi
pop esi
ret 8
loc_6d0568:
fld dword ptr [esp + 0Ch]
fcomp dword ptr [esi + 8]
fnstsw ax
test ah, 5
jp short loc_6d0585
xor eax, eax
lea ecx, [edx - 1]
test ecx, ecx
setl al
dec eax
and eax, ecx
loc_6d0583:
mov byte ptr [edi], al
loc_6d0585:
pop edi
pop esi
ret 8
db 090h,090h,090h,090h,090h,090h
.text ends
end
