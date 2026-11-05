.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN15CAEAudioChannel15IsBufferPlayingEv:near
extern _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb:near
extern __ftol2:near
extern fZero:byte
extern sub_4d7a50:near
extern unk_858628:byte
extern unk_858c54:byte
public _ZN19CAEStreamingChannel25SetFrequencyScalingFactorEf
public loc_4f20c5
public loc_4f20d1
public loc_4f20e1
public loc_4f2158
public loc_4f2159
public loc_4f2163
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel25SetFrequencyScalingFactorEf:
push ecx
fld dword ptr [esp + 8]
push esi
fcomp dword ptr ds:[fZero]
push edi
mov esi, ecx
fnstsw ax
test ah, 044h
jp short loc_4f20d1
mov eax, dword ptr [esi + 8]
test eax, eax
je near ptr loc_4f2163
mov eax, dword ptr [esi + 060074h]
mov edi, 0FFFFFFF9h
cmp eax, edi
je near ptr loc_4f2163
call near ptr _ZN15CAEAudioChannel15IsBufferPlayingEv
test al, al
je near ptr loc_4f2163
mov eax, dword ptr [esi + 8]
push 1
push 023h
push 0C2C80000h
push eax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4f20c5
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
loc_4f20c5:
mov dword ptr [esi + 060074h], edi
pop edi
pop esi
pop ecx
ret 4
loc_4f20d1:
mov edx, dword ptr [esi + 040h]
fild dword ptr [esi + 040h]
test edx, edx
jge short loc_4f20e1
fadd dword ptr ds:[unk_858c54]
loc_4f20e1:
fmul dword ptr [esp + 010h]
call near ptr __ftol2
mov ecx, esi
push eax
call near ptr sub_4d7a50
cmp dword ptr [esi + 060074h], -7
jne short loc_4f2163
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4f2159
mov ecx, dword ptr [eax]
push ebx
push 0FFFFD8F0h
push eax
call dword ptr [ecx + 03Ch]
mov bl, byte ptr [esi + 044h]
mov eax, dword ptr [esi + 8]
mov edx, dword ptr [eax]
xor ecx, ecx
test bl, bl
setne cl
push ecx
push 0
push 0
push eax
call dword ptr [edx + 030h]
mov edx, dword ptr [esi + 034h]
mov eax, dword ptr [esi + 8]
push 0
push 023h
push edx
push eax
mov ecx, offset AESmoothFadeThread
call near ptr _ZN19CAESmoothFadeThread11RequestFadeEP9OALSourcefsb
test al, al
jne short loc_4f2158
fld dword ptr [esi + 034h]
mov edi, dword ptr [esi + 8]
fmul dword ptr ds:[unk_858628]
mov ebx, dword ptr [edi]
call near ptr __ftol2
push eax
push edi
call dword ptr [ebx + 03Ch]
loc_4f2158:
pop ebx
loc_4f2159:
mov dword ptr [esi + 060074h], 0FFFFFFFFh
loc_4f2163:
pop edi
pop esi
pop ecx
ret 4
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
