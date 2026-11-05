.686p
.xmm
option dotname
option casemap:none
assume cs:nothing, ds:nothing, es:nothing, ss:nothing, fs:nothing, gs:nothing
extern AESmoothFadeThread:byte
extern _ZN15CAEAudioChannel20SetOriginalFrequencyEj:near
extern __ftol2:near
extern sub_4eea50:near
extern unk_858628:byte
public _ZN19CAEStreamingChannel4PlayEsaf
public loc_4f1d7a
public loc_4f1da0
public loc_4f1dd5
.text segment byte public use32 'CODE'
_ZN19CAEStreamingChannel4PlayEsaf:
push esi
mov esi, ecx
mov ecx, dword ptr [esi + 06006Ch]
test ecx, ecx
je near ptr loc_4f1dd5
mov eax, dword ptr [esi + 8]
test eax, eax
je short loc_4f1dd5
mov eax, dword ptr [ecx]
call dword ptr [eax + 014h]
push eax
mov ecx, esi
call near ptr _ZN15CAEAudioChannel20SetOriginalFrequencyEj
mov eax, dword ptr [esi + 060074h]
cmp eax, -7
je short loc_4f1d7a
mov cl, byte ptr [esp + 0Ch]
and cl, 1
mov byte ptr [esi + 061h], cl
loc_4f1d7a:
cmp eax, -5
jne short loc_4f1da0
mov edx, dword ptr [esi + 8]
push edx
mov ecx, offset AESmoothFadeThread
call near ptr sub_4eea50
mov eax, dword ptr [esi + 8]
mov ecx, dword ptr [eax]
push eax
call dword ptr [ecx + 048h]
mov dword ptr [esi + 060074h], 0FFFFFFFAh
loc_4f1da0:
fld dword ptr [esi + 034h]
push ebx
fmul dword ptr ds:[unk_858628]
push edi
mov edi, dword ptr [esi + 8]
mov dword ptr [esi + 060074h], 0FFFFFFFFh
mov ebx, dword ptr [edi]
call near ptr __ftol2
push eax
push edi
call dword ptr [ebx + 03Ch]
mov esi, dword ptr [esi + 8]
mov edx, dword ptr [esi]
push 1
push 0
push 0
push esi
call dword ptr [edx + 030h]
pop edi
pop ebx
loc_4f1dd5:
pop esi
ret 0Ch
db 090h,090h,090h,090h,090h,090h,090h
.text ends
end
