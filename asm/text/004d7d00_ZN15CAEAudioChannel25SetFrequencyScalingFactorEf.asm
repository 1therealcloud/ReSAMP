.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
extern __ftol2:near
extern fZero:byte
extern unk_858628:byte
extern unk_858c54:byte
public _ZN15CAEAudioChannel25SetFrequencyScalingFactorEf
public loc_4d7d4e
public loc_4d7d57
public loc_4d7d67
public loc_4d7d8b
public loc_4d7dcd
public loc_4d7e1b
public loc_4d7e1f
.text segment byte public use32 'CODE'
_ZN15CAEAudioChannel25SetFrequencyScalingFactorEf:
push ecx
fld dword ptr [esp + 8]
push ebx
fcomp dword ptr ds:[fZero]
push esi
mov esi, ecx
fnstsw ax
test ah, 044h
jp short loc_4d7d57
mov eax, dword ptr [esi + 8]
test eax, eax
mov ebx, 1
je short loc_4d7d4e
mov cl, byte ptr [esi + 038h]
test cl, cl
jne short loc_4d7d4e
test byte ptr [esi + 05Ch], bl
je short loc_4d7d4e
push ebx
push -1
push 0C2C80000h
push eax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4d7d4e
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
loc_4d7d4e:
mov byte ptr [esi + 038h], bl
pop esi
pop ebx
pop ecx
ret 4
loc_4d7d57:
mov edx, dword ptr [esi + 040h]
fild dword ptr [esi + 040h]
test edx, edx
jge short loc_4d7d67
fadd dword ptr ds:[unk_858c54]
loc_4d7d67:
fmul dword ptr [esp + 010h]
call near ptr __ftol2
mov ecx, dword ptr [esi + 03Ch]
movzx eax, ax
cmp ecx, eax
je short loc_4d7d8b
mov ecx, dword ptr [esi + 8]
test ecx, ecx
mov dword ptr [esi + 03Ch], eax
je short loc_4d7d8b
mov edx, dword ptr [ecx]
push eax
push ecx
call dword ptr [edx + 044h]
loc_4d7d8b:
mov al, byte ptr [esi + 038h]
test al, al
je near ptr loc_4d7e1f
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4d7e1b
push 0
lea edx, [esp + 014h]
push edx
mov dword ptr [esp + 018h], 0
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 010h]
mov ecx, dword ptr [esp + 010h]
test ecx, ecx
seta bl
test bl, bl
je short loc_4d7dcd
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push 0FFFFD8F0h
push eax
call dword ptr [ecx + 03Ch]
loc_4d7dcd:
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
xor ecx, ecx
cmp byte ptr [esi + 044h], cl
setne cl
push ecx
push 0
push 0
push eax
call dword ptr [edx + 030h]
test bl, bl
je short loc_4d7e1b
mov edx, dword ptr [esi + 034h]
mov eax, dword ptr [esi + 8]
push 0
push -2
push edx
push eax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4d7e1b
fld dword ptr [esi + 034h]
push edi
fmul dword ptr ds:[unk_858628]
mov edi, dword ptr [esi + 8]
mov ebx, dword ptr [edi]
call near ptr __ftol2
push eax
push edi
call dword ptr [ebx + 03Ch]
pop edi
loc_4d7e1b:
mov byte ptr [esi + 038h], 0
loc_4d7e1f:
pop esi
pop ebx
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h,090h,090h,090h,090h
.text ends
end
